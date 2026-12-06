-- Review fixes: privacy, a parking bug, rate limits and lighter board reads.
-- Every signature stays the same, so installed apps keep working.
--
-- 1. The board tables were readable over the REST API. The policy on
--    board_reply did not hide deleted replies, so any resident could still read
--    a reply its author deleted or a manager removed. The app reads the board
--    only through the ba_* functions, so direct reads are closed.
-- 2. Leaving a building now goes through the same detach as a removal or a
--    deleted account. Before, a neighbour who left kept the parking spaces they
--    had booked, and nobody could cancel those bookings.
-- 3. Publishing and replying get a generous rate limit (RATE_LIMITED).
-- 4. ba_board and ba_board_page list the visible posts once instead of two to
--    four times, and ba_committee reads without locking the building row.
-- 5. ba_state reports each building's change counter, so the app can skip
--    reloading a board that has not changed.
-- 6. Join codes come from a cryptographic random source instead of random().

-- 1. The board is read through RPCs only.
drop policy board_post_read on public.board_post;
drop policy board_reply_read on public.board_reply;
drop policy board_reaction_read on public.board_reaction;
revoke select on public.board_post, public.board_reply, public.board_reaction from authenticated;

-- 2. Leaving shares the detach used by removal and account deletion.
create or replace function app.ba_leave(p_building uuid)
returns void language plpgsql security definer set search_path = '' as $$
declare u uuid := app.require_user(); m public.community_member; active boolean;
begin
  perform app.require_terms();
  -- Serialize leaving, joining, approving and archiving in the same order.
  select status = 'active' into active from public.building where id = p_building for update;
  select * into m from public.community_member
    where building_id = p_building and user_id = u and status = 'approved' for update;
  if not found then raise exception 'ACCESS_DENIED'; end if;
  if active and m.is_building_admin and not exists(select 1 from public.community_member
    where building_id = p_building and status = 'approved' and is_building_admin and id <> m.id)
    then raise exception 'LAST_BUILDING_ADMIN'; end if;
  perform app.ba_detach_member(m.id, 'withdrawn', 'community.leave');
end $$;

-- 3. Rate limits. A busy neighbour stays far below them; a flood does not.
create or replace function app.ba_publish(p_building uuid, p_body text, p_kind text)
returns uuid language plpgsql security definer set search_path = '' as $$
declare u uuid := app.require_user(); p uuid; apartment_number text;
begin
  if not app.ba_resident(p_building) then raise exception 'ACCESS_DENIED'; end if;
  if coalesce(char_length(btrim(p_body)), 0) not between 1 and 2000 or p_kind is null or p_kind not in ('notice', 'request') then raise exception 'INVALID_ARGUMENT'; end if;
  if (select count(*) from public.board_post where author_id = u and building_id = p_building
      and created_at > now() - interval '1 day') >= 30 then raise exception 'RATE_LIMITED'; end if;
  select coalesce(d.number, a.number) || case when nullif(d.entrance, '') is null then '' else ' · כניסה ' || d.entrance end into apartment_number from public.community_member m join public.apartment a on a.id = m.apartment_id
    left join public.community_apartment d on d.apartment_id = a.id
    where m.building_id = p_building and m.user_id = u and m.status = 'approved';
  insert into public.board_post(building_id, author_id, apartment, kind, body) values(p_building, u, apartment_number, p_kind, btrim(p_body)) returning id into p;
  perform app.audit(p_building, 'board.publish', 'board_post', p);
  return p;
end $$;

create or replace function app.ba_post_action(p_post uuid, p_action text, p_text text, p_emoji text)
returns void language plpgsql security definer set search_path = '' as $$
declare u uuid := app.require_user(); p public.board_post;
begin
  select * into p from public.board_post where id = p_post and deleted_at is null for update;
  if p.id is null or not app.ba_resident(p.building_id) then raise exception 'ACCESS_DENIED'; end if;
  if p_action in ('edit', 'close') and p.author_id <> u then raise exception 'ACCESS_DENIED'; end if;
  if p_action = 'pin' and not app.ba_admin(p.building_id) then raise exception 'ACCESS_DENIED'; end if;
  if p_action = 'delete' and p.author_id <> u and not app.ba_admin(p.building_id) then raise exception 'ACCESS_DENIED'; end if;
  case p_action
    when 'edit' then
      if coalesce(char_length(btrim(p_text)), 0) not between 1 and 2000 then raise exception 'INVALID_ARGUMENT'; end if;
      update public.board_post set body = btrim(p_text), edited_at = now(), updated_at = now() where id = p_post;
    when 'close' then update public.board_post set closed = not closed, updated_at = now() where id = p_post;
    when 'pin' then update public.board_post set pinned = not pinned, updated_at = now() where id = p_post;
    when 'delete' then
      update public.board_post set deleted_at = now(), updated_at = now() where id = p_post;
      update public.board_report set status = 'removed', resolved_at = now(), resolved_by = u
        where post_id = p_post and status = 'open';
    when 'reply' then
      if p.closed then raise exception 'POST_CLOSED'; end if;
      if coalesce(char_length(btrim(p_text)), 0) not between 1 and 1000 then raise exception 'INVALID_ARGUMENT'; end if;
      if (select count(*) from public.board_reply where author_id = u
          and created_at > now() - interval '1 hour') >= 100 then raise exception 'RATE_LIMITED'; end if;
      insert into public.board_reply(building_id, post_id, author_id, body) values(p.building_id, p_post, u, btrim(p_text));
      -- One unread update per post, however many neighbours answer.
      if p.author_id <> u and not exists(select 1 from public.notification n where n.user_id = p.author_id
          and n.type = 'board.reply' and n.entity_id = p_post and n.read_at is null) then
        perform app.notify(p.author_id, p.building_id, 'board.reply', '{}', '/board', p_post);
      end if;
    when 'react' then
      if p_emoji is null or p_emoji not in ('💚', '🙌', '😊') then raise exception 'INVALID_ARGUMENT'; end if;
      delete from public.board_reaction where post_id = p_post and user_id = u and emoji = p_emoji;
      if not found then insert into public.board_reaction(building_id, post_id, user_id, emoji) values(p.building_id, p_post, u, p_emoji); end if;
    else raise exception 'INVALID_ARGUMENT';
  end case;
  if p_action in ('edit', 'close', 'pin', 'delete') then perform app.audit(p.building_id, 'board.' || p_action, 'board_post', p_post); end if;
end $$;

-- 4. One pass over the visible posts per call.
create or replace function app.ba_board(p_building uuid)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare u uuid := app.require_user();
begin
  if not app.ba_resident(p_building) then raise exception 'ACCESS_DENIED'; end if;
  return coalesce((select jsonb_agg(app.ba_post_json(t.p, u) order by (t.p).pinned desc, (t.p).created_at desc)
    from (select v as p from app.ba_visible_posts(p_building, u, null) v
      order by v.pinned desc, v.created_at desc limit 100) t), '[]');
end $$;

create or replace function app.ba_board_page(p_building uuid, p_before timestamptz, p_query text, p_limit integer)
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare u uuid := app.require_user(); n integer := coalesce(p_limit, 30);
  q text := nullif(btrim(coalesce(p_query, '')), ''); pattern text; rows jsonb; more boolean;
begin
  if not app.ba_resident(p_building) then raise exception 'ACCESS_DENIED'; end if;
  if n not between 1 and 50 or char_length(coalesce(q, '')) > 60 then raise exception 'INVALID_ARGUMENT'; end if;
  if q is not null then
    pattern := '%' || replace(replace(replace(q, '\', '\\'), '%', '\%'), '_', '\_') || '%';
  end if;
  with visible as materialized (select v as p from app.ba_visible_posts(p_building, u, pattern) v),
  page as (select (x.p).id id, (x.p).created_at created_at from visible x
    where p_before is null or (x.p).created_at < p_before
    order by (x.p).created_at desc, (x.p).id desc limit n + 1),
  head as (select g.id from page g order by g.created_at desc, g.id desc limit n),
  pins as (select (x.p).id id from visible x where (x.p).pinned and p_before is null and pattern is null
    order by (x.p).created_at desc limit 20)
  select coalesce(jsonb_agg(app.ba_post_json(x.p, u) order by (x.p).created_at desc, (x.p).id desc), '[]'),
    (select count(*) from page) > n
    into rows, more
    from visible x where (x.p).id in (select id from head union select id from pins);
  return jsonb_build_object('posts', rows, 'has_more', more);
end $$;

-- Reading the committee page takes no lock on the building row; writers still do.
create or replace function app.ba_committee(p_building uuid)
returns jsonb language plpgsql security definer set search_path = '' as $$
declare u uuid := app.require_user(); a uuid;
  boss boolean := app.ba_committee_member(p_building);
  s public.committee_settings; today date := (now() at time zone 'Asia/Jerusalem')::date;
  month date := date_trunc('month', (now() at time zone 'Asia/Jerusalem'))::date;
begin
  perform app.require_terms();
  if not app.ba_resident(p_building) then raise exception 'ACCESS_DENIED'; end if;
  select apartment_id into strict a from public.community_member
    where building_id = p_building and user_id = u and status = 'approved';
  select * into s from public.committee_settings where building_id = p_building;
  -- The monthly fee opens itself the first time anyone looks in a new month.
  -- Opened after its usual day (say, set up mid-month), it gets a week to pay.
  if s.monthly_amount > 0 then
    insert into public.committee_charge(building_id, kind, title, amount, due_on, period)
      values(p_building, 'monthly', 'דמי ועד', s.monthly_amount,
        greatest(month + (s.monthly_due_day - 1), today + 7), month)
      on conflict (building_id, period) where kind = 'monthly' do nothing;
  end if;
  return jsonb_build_object(
    'is_committee', boss,
    'committee', coalesce((select jsonb_agg(coalesce(nullif(p.full_name, ''), 'שכן') order by m.created_at)
      from public.community_member m join public.profile p on p.id = m.user_id
      where m.building_id = p_building and m.status = 'approved' and (m.is_building_admin or m.is_committee)), '[]'),
    -- Residents the committee can add or remove; only for the committee.
    'members', case when boss then coalesce((select jsonb_agg(jsonb_build_object(
        'id', m.id, 'name', coalesce(nullif(p.full_name, ''), 'שכן'), 'apartment', coalesce(d.number, ap.number),
        'is_admin', m.is_building_admin, 'is_committee', m.is_building_admin or m.is_committee)
        order by coalesce(d.number, ap.number), m.created_at)
      from public.community_member m join public.profile p on p.id = m.user_id
      join public.apartment ap on ap.id = m.apartment_id left join public.community_apartment d on d.apartment_id = ap.id
      where m.building_id = p_building and m.status = 'approved'), '[]') else '[]'::jsonb end,
    'settings', jsonb_build_object(
      'monthly_amount', coalesce(s.monthly_amount, 0), 'monthly_due_day', coalesce(s.monthly_due_day, 10),
      'bit_link', coalesce(s.bit_link, ''), 'paybox_link', coalesce(s.paybox_link, ''), 'cash_note', coalesce(s.cash_note, '')),
    'charges', coalesce((select jsonb_agg(x.data order by x.due_on desc, x.created_at desc) from (
      select c.due_on, c.created_at, jsonb_build_object(
        'id', c.id, 'kind', c.kind, 'title', c.title, 'notes', c.notes, 'amount', c.amount,
        'due_on', c.due_on, 'period', c.period, 'created_at', c.created_at,
        'my_status', coalesce((select p.status from public.committee_payment p where p.charge_id = c.id and p.apartment_id = a), ''),
        'households', h.n,
        'paid', (select count(*) from public.committee_payment p where p.charge_id = c.id and p.status = 'confirmed'
          and p.apartment_id in (select apartment_id from public.community_member where building_id = p_building and status = 'approved')),
        'apartments', case when boss then coalesce((select jsonb_agg(jsonb_build_object(
            'apartment_id', ap.id, 'apartment', coalesce(d.number, ap.number),
            'status', coalesce(p.status, ''), 'method', coalesce(p.method, '')) order by coalesce(d.number, ap.number))
          from public.apartment ap left join public.community_apartment d on d.apartment_id = ap.id
          left join public.committee_payment p on p.charge_id = c.id and p.apartment_id = ap.id
          where ap.id in (select apartment_id from public.community_member where building_id = p_building and status = 'approved')), '[]')
          else '[]'::jsonb end) data
      from public.committee_charge c
      cross join lateral (select count(distinct apartment_id) n from public.community_member
        where building_id = p_building and status = 'approved') h
      where c.building_id = p_building and c.cancelled_at is null
        and (c.due_on >= today - 180 or not exists(select 1 from public.committee_payment p
          where p.charge_id = c.id and p.apartment_id = a and p.status = 'confirmed'))
      order by c.due_on desc, c.created_at desc limit 60) x), '[]'));
end $$;

-- 5. ba_state: each home carries 'board_version', its building's change counter.
create or replace function app.ba_state()
returns jsonb language plpgsql stable security definer set search_path = '' as $$
declare u uuid := app.require_user();
begin
  perform app.require_terms();
  return jsonb_build_object(
    'is_platform_admin', app.is_platform_admin(),
    'profile', (select jsonb_build_object('full_name', p.full_name, 'phone', coalesce(p.phone_e164, ''), 'email', coalesce(a.email, ''))
      from public.profile p join auth.users a on a.id = p.id where p.id = u),
    'homes', coalesce((select jsonb_agg(jsonb_build_object(
      'id', b.id, 'name', b.name, 'address', b.address, 'apartment', coalesce(d.number, a.number), 'entrance', coalesce(nullif(d.entrance, ''), m.entrance), 'household_name', coalesce(h.display_name, ''),
      'entrances', coalesce(s.entrance_count, 1), 'code', b.join_code,
      'open_reports', case when m.is_building_admin then (select count(*) from public.board_report r
        where r.building_id = b.id and r.status = 'open') else 0 end,
      'board_version', coalesce((select g.version from public.community_signal g where g.building_id = b.id), 0),
      'is_admin', m.is_building_admin, 'is_committee', m.is_committee, 'is_apartment_admin', m.is_apartment_admin)
      order by m.created_at) from public.community_member m join public.building b on b.id = m.building_id
      join public.apartment a on a.id = m.apartment_id left join public.community_settings s on s.building_id = b.id
      left join public.community_household h on h.apartment_id = a.id
      left join public.community_apartment d on d.apartment_id = a.id
      where m.user_id = u and m.status = 'approved' and b.status = 'active'), '[]'),
    'approval_updates', coalesce((select jsonb_agg(jsonb_build_object(
      'id', x.id, 'building_id', x.building_id, 'building_name', x.building_name) order by x.created_at desc, x.id)
      from (select n.id, n.building_id, b.name building_name, n.created_at
        from public.notification n join public.building b on b.id = n.building_id
        join public.community_member m on m.id = n.entity_id and m.building_id = b.id
        where n.user_id = u and m.user_id = u and m.status = 'approved' and b.status = 'active'
          and n.type = 'community.application_approved' and n.read_at is null
        order by n.created_at desc, n.id limit 100) x), '[]'),
    -- Board and parking updates need a current membership; a declined request or
    -- a removal is exactly the update a former member still has to see.
    'notifications', coalesce((select jsonb_agg(x.data order by x.created_at desc, x.id) from (
      select n.id, n.created_at, jsonb_build_object(
        'id', n.id, 'type', n.type, 'building_id', n.building_id, 'building_name', b.name,
        'entity_id', n.entity_id, 'created_at', n.created_at,
        'text', case
          when n.type in ('board.reply', 'board.report') then
            (select left(bp.body, 80) from public.board_post bp where bp.id = n.entity_id and bp.deleted_at is null)
          when n.type like 'parking.%' then
            (select coalesce(cs.removed_label, ps.label) from public.community_parking_offer o
              join public.community_parking_space cs on cs.space_id = o.space_id
              join public.parking_space ps on ps.id = o.space_id where o.id = n.entity_id)
          when n.type in ('committee.inquiry', 'committee.inquiry_reply') then
            (select i.subject from public.committee_inquiry i where i.id = n.entity_id) end,
        'starts_at', case when n.type like 'parking.%' then
          (select o.starts_at from public.community_parking_offer o where o.id = n.entity_id) end) data
      from public.notification n join public.building b on b.id = n.building_id
      where n.user_id = u and n.read_at is null
        and n.type in ('community.application_rejected', 'community.member_removed', 'board.reply',
          'board.report', 'parking.booked', 'parking.booking_cancelled', 'parking.offer_cancelled',
          'committee.inquiry', 'committee.inquiry_reply')
        and (n.type in ('community.application_rejected', 'community.member_removed')
          or (b.status = 'active' and exists(select 1 from public.community_member m
            where m.building_id = n.building_id and m.user_id = u and m.status = 'approved'
              and (n.type <> 'board.report' or m.is_building_admin)
              -- A new inquiry is for whoever is on the committee now; a deleted
              -- inquiry (its author deleted the account) leaves no update behind.
              and (n.type <> 'committee.inquiry' or m.is_building_admin or m.is_committee)
              and (n.type not in ('committee.inquiry', 'committee.inquiry_reply')
                or exists(select 1 from public.committee_inquiry i where i.id = n.entity_id)))))
      order by n.created_at desc, n.id limit 50) x), '[]'),
    'applications', coalesce((select jsonb_agg(jsonb_build_object(
      'id', m.id, 'building_id', b.id, 'building_name', b.name, 'building_address', b.address,
      'apartment', coalesce(d.number, a.number), 'floor', m.floor, 'entrance', m.entrance,
      'apartment_has_admin', m.requires_apartment_approval,
      'building_approved', m.building_approved, 'apartment_approved', m.apartment_approved,
      'mine', m.user_id = u, 'applicant_name', p.full_name,
      'can_approve_building', app.ba_admin(m.building_id),
      'can_approve_apartment', app.ba_apartment_admin(m.apartment_id)) order by m.created_at)
      from public.community_member m join public.building b on b.id = m.building_id
      join public.apartment a on a.id = m.apartment_id left join public.community_apartment d on d.apartment_id = a.id
      join public.profile p on p.id = m.user_id
      where m.status = 'pending' and b.status = 'active' and
        (m.user_id = u or app.ba_admin(m.building_id) or app.ba_apartment_admin(m.apartment_id))), '[]'));
end $$;

-- 6. Eight characters from 32 symbols, each from one random byte (256 = 8 × 32,
--    so no symbol is favoured). Bytes 6 and 8 of a v4 UUID are not fully random.
create or replace function app.new_join_code()
returns text language plpgsql set search_path = '' as $$
declare
  alphabet constant text := 'ABCDEFGHJKLMNPQRSTUVWXYZ23456789';
  code text;
begin
  loop
    select string_agg(substr(alphabet, 1 + get_byte(r, i) % 32, 1), '' order by i) into code
    from (select uuid_send(gen_random_uuid()) r) x, unnest(array[0, 1, 2, 3, 4, 5, 9, 10]) i;
    exit when not exists (select 1 from public.building where join_code = code);
  end loop;
  return code;
end $$;
revoke execute on function app.new_join_code() from public, anon, authenticated;
