-- Review fixes: closed board tables, leaving frees parking, rate limits, board
-- reads, the change counter in ba_state and join codes.
--   psql -v ON_ERROR_STOP=1 -f supabase/tests/review_fixes_test.sql

begin;
\ir kit.sql
insert into auth.users(id,email,raw_user_meta_data)
select ('d1000000-0000-4000-8000-'||lpad(i::text,12,'0'))::uuid,'review-'||i||'@example.test','{"full_name":"Review tester"}'::jsonb from generate_series(1,3)i;
create table t.v(k text primary key,v text); grant all on t.v to public;
create function t.get(k text) returns text language sql as $$select v from t.v where t.v.k=$1$$;
create function t.put(k text,v text) returns void language sql as $$insert into t.v values($1,$2) on conflict(k) do update set v=excluded.v$$;
grant execute on function t.get(text),t.put(text,text) to public;

-- A building with a manager (1) and a neighbour (2).
select t.as_user('d1000000-0000-4000-8000-000000000001');
select accept_legal_documents(array['terms_of_service','privacy_policy']::legal_doc_type[],'he');
select t.put('b',ba_create_home_v2('Review test',null,'1')::text);
select t.put('code',ba_state()->'homes'->0->>'code');
select t.as_user('d1000000-0000-4000-8000-000000000002');
select accept_legal_documents(array['terms_of_service','privacy_policy']::legal_doc_type[],'he');
select t.put('m2',ba_apply_home(t.get('code'),'2')::text);
select t.as_user('d1000000-0000-4000-8000-000000000001'); select ba_approve(t.get('m2')::uuid,'building');

-- 1. Board tables are not readable directly; deleted replies stay hidden.
select t.put('post',ba_publish(t.get('b')::uuid,'Hello','notice')::text);
select t.as_user('d1000000-0000-4000-8000-000000000002');
select ba_post_action(t.get('post')::uuid,'reply','a secret I regret','');
select t.put('reply',(ba_board(t.get('b')::uuid)->0->'replies'->0->>'id'));
select ba_reply_action(t.get('reply')::uuid,'delete',null);
select t.as_user('d1000000-0000-4000-8000-000000000001');
select t.throws('replies cannot be read over the API',$$select * from board_reply$$,'42501');
select t.throws('posts cannot be read over the API',$$select * from board_post$$,'42501');
select t.throws('reactions cannot be read over the API',$$select * from board_reaction$$,'42501');
select t.ok('the deleted reply is gone from the board',
  jsonb_array_length(ba_board(t.get('b')::uuid)->0->'replies')=0);
select t.ok('the board RPC still works for residents',
  ba_board(t.get('b')::uuid)->0->>'text'='Hello');

-- 4. One pass over the posts gives the same answers as before.
select ba_post_action(t.get('post')::uuid,'pin',null,null);
select t.put('p2',ba_publish(t.get('b')::uuid,'Second','request')::text);
select t.put('p3',ba_publish(t.get('b')::uuid,'Third','notice')::text);
select t.as_admin();
update board_post set created_at=now()-interval '3 hours' where id=t.get('post')::uuid;
update board_post set created_at=now()-interval '2 hours' where id=t.get('p2')::uuid;
select t.as_user('d1000000-0000-4000-8000-000000000001');
select t.ok('the live board shows pinned first, then newest',
  (select array_agg(x->>'text' order by o) from jsonb_array_elements(ba_board(t.get('b')::uuid)) with ordinality e(x,o))
  = array['Hello','Third','Second']);
select t.ok('a page of two has more and keeps the pinned post',
  (ba_board_page(t.get('b')::uuid,null,null,2)->>'has_more')::boolean
  and (select array_agg(x->>'text' order by o) from jsonb_array_elements(ba_board_page(t.get('b')::uuid,null,null,2)->'posts') with ordinality e(x,o))
    = array['Third','Second','Hello']);
select t.ok('the last page has no more',
  not (ba_board_page(t.get('b')::uuid,now()-interval '150 minutes',null,2)->>'has_more')::boolean
  and jsonb_array_length(ba_board_page(t.get('b')::uuid,now()-interval '150 minutes',null,2)->'posts')=1);
select t.ok('search finds one post and leaves pins out',
  (select array_agg(x->>'text') from jsonb_array_elements(ba_board_page(t.get('b')::uuid,null,'sec',30)->'posts') x)
  = array['Second']);

-- 5. ba_state carries the change counter, and a change moves it.
select t.put('v1',ba_state()->'homes'->0->>'board_version');
select ba_post_action(t.get('p3')::uuid,'react',null,'💚');
select t.ok('a reaction moves the board version',
  (ba_state()->'homes'->0->>'board_version')::bigint > t.get('v1')::bigint);

-- 3. Rate limits.
select t.as_admin();
insert into board_post(building_id,author_id,apartment,kind,body)
  select t.get('b')::uuid,'d1000000-0000-4000-8000-000000000002','2','notice','x' from generate_series(1,30);
insert into board_reply(building_id,post_id,author_id,body)
  select t.get('b')::uuid,t.get('p3')::uuid,'d1000000-0000-4000-8000-000000000002','x' from generate_series(1,100);
select t.as_user('d1000000-0000-4000-8000-000000000002');
select t.throws('a flood of posts is limited',$$select ba_publish(t.get('b')::uuid,'one more','notice')$$,'RATE_LIMITED');
select t.throws('a flood of replies is limited',$$select ba_post_action(t.get('p3')::uuid,'reply','one more',null)$$,'RATE_LIMITED');
select t.as_user('d1000000-0000-4000-8000-000000000001');
select t.lives('a neighbour below the limit still posts',$$select ba_publish(t.get('b')::uuid,'fine','notice')$$);

-- 2. Leaving frees the parking a neighbour booked.
select t.put('space',ba_parking_add(t.get('b')::uuid,'P1','','')::text);
select t.put('offer',ba_parking_publish(t.get('space')::uuid,now()+interval '1 hour',now()+interval '3 hours')::text);
select t.as_user('d1000000-0000-4000-8000-000000000002');
select ba_parking_book(t.get('offer')::uuid);
select ba_leave(t.get('b')::uuid);
select t.as_user('d1000000-0000-4000-8000-000000000001');
select t.ok('the space is available again after the guest left',
  (select o->>'status' from jsonb_array_elements(ba_parking(t.get('b')::uuid)->'offers') o where o->>'id'=t.get('offer'))='available');
select t.as_admin();
select t.ok('the booking is cancelled by the person who left',
  (select status='cancelled' and cancelled_by='d1000000-0000-4000-8000-000000000002'
     from community_parking_booking where offer_id=t.get('offer')::uuid));
select t.ok('leaving is still audited as a leave',
  exists(select 1 from audit_log where action='community.leave' and target_id=t.get('m2')::uuid));
select t.ok('the member who left is withdrawn',
  (select status from community_member where id=t.get('m2')::uuid)='withdrawn');

-- ba_committee reads without the building lock and still checks access.
select t.as_user('d1000000-0000-4000-8000-000000000002');
select t.throws('a former resident cannot read the committee',$$select ba_committee(t.get('b')::uuid)$$,'ACCESS_DENIED');
select t.as_user('d1000000-0000-4000-8000-000000000001');
select t.ok('the manager reads the committee',(ba_committee(t.get('b')::uuid)->>'is_committee')::boolean);

-- 6. Join codes.
select t.as_admin();
select t.ok('join codes are 8 symbols from the alphabet',
  (select bool_and(app.new_join_code() ~ '^[ABCDEFGHJKLMNPQRSTUVWXYZ23456789]{8}$') from generate_series(1,200)));
select t.ok('join codes vary',(select count(distinct app.new_join_code())=200 from generate_series(1,200)));
select t.ok('clients cannot mint join codes',not has_function_privilege('authenticated','app.new_join_code()','EXECUTE'));

\ir report.sql
rollback;
