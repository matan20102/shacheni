-- Board photos that no post shows any more are removed by the app of the person who
-- uploaded them: Storage objects cannot be deleted from SQL, and the uploader is the
-- one allowed to delete them. This lists what that app may remove.
--   unused = no live post shows it (never published, or its post was deleted or removed)
--   an hour's grace, so a photo uploaded for a post that is being published is left alone

create function app.ba_my_unused_images() returns text[]
language sql stable security definer set search_path = '' as $$
  select coalesce(array_agg(o.name order by o.name), '{}') from storage.objects o
  where o.bucket_id = 'board-images' and app.board_image_uploader(o.name) = app.require_user()
    and o.created_at < now() - interval '1 hour'
    and not exists(select 1 from public.board_post p where p.images @> array[o.name] and p.deleted_at is null)
$$;
create function public.ba_my_unused_images() returns text[]
language sql stable security invoker set search_path = '' as $$ select app.ba_my_unused_images() $$;
revoke all on function app.ba_my_unused_images(), public.ba_my_unused_images() from public, anon, authenticated;
grant execute on function app.ba_my_unused_images(), public.ba_my_unused_images() to authenticated;
