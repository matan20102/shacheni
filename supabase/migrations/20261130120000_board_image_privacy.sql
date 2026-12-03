-- Board photos: neighbours see a photo only while a live post shows it, and the
-- app can list a person's photos to remove them before deleting the account.
-- Storage objects cannot be deleted from SQL, so clean-up runs through the Storage API.

create index board_post_images_idx on public.board_post using gin (images) where cardinality(images) > 0;

-- The uploader always; residents only while a post that is not deleted shows the image.
-- A post removed after a report takes its photos with it.
create function app.board_image_readable(object_name text) returns boolean
language sql stable security definer set search_path = '' as $$
  select app.board_image_uploader(object_name) = (select auth.uid())
    or (app.ba_resident(app.board_image_building(object_name)) and exists(select 1 from public.board_post p
      where p.building_id = app.board_image_building(object_name) and p.images @> array[object_name]
        and p.deleted_at is null))
$$;
revoke all on function app.board_image_readable(text) from public, anon, authenticated;
grant execute on function app.board_image_readable(text) to authenticated;

drop policy board_images_select on storage.objects;
create policy board_images_select on storage.objects for select to authenticated
  using (bucket_id = 'board-images' and app.board_image_readable(name));

-- Every photo the caller uploaded, in any building.
create function app.ba_my_images() returns text[]
language sql stable security definer set search_path = '' as $$
  select coalesce(array_agg(o.name order by o.name), '{}') from storage.objects o
  where o.bucket_id = 'board-images' and app.board_image_uploader(o.name) = app.require_user()
$$;
create function public.ba_my_images() returns text[]
language sql stable security invoker set search_path = '' as $$ select app.ba_my_images() $$;
revoke all on function app.ba_my_images(), public.ba_my_images() from public, anon, authenticated;
grant execute on function app.ba_my_images(), public.ba_my_images() to authenticated;
