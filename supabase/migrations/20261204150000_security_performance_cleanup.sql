-- Security, performance and dead-code clean-up. No behaviour of the app changes.
--
-- 1. The first prototype's API is gone from the app since October, but its
--    SECURITY DEFINER functions were still callable by any signed-in user over
--    /rest/v1/rpc (create_building, set_building_units, admin_decide_membership
--    and others that write to shared tables). They, and the helpers only they
--    used, are removed. The consent gate the app still uses stays.
-- 2. Helpers in the app schema were executable by everyone, including anon. Only
--    those that row-level policies evaluate in the caller's name keep that; the
--    rest run inside SECURITY DEFINER functions or as triggers and need no grant.
-- 3. Indexes for foreign keys that had none, so deletes and joins on the parent
--    stop scanning the child table.
-- 4. legal_document had two permissive SELECT policies evaluated on every read;
--    they become one with the same meaning.

-- 1. Legacy entry points and their private helpers.
drop function public.accept_building_agreement_and_activate(uuid, text);
drop function public.admin_decide_membership(uuid, text, text, uuid[]);
drop function public.admin_get_building(uuid);
drop function public.admin_list_applications(uuid);
drop function public.create_building(text, text, text, integer, integer);
drop function public.get_current_legal_documents(public.legal_doc_type[], text);
drop function public.get_join_info(uuid);
drop function public.get_my_access();
drop function public.leave_building();
drop function public.platform_list_buildings();
drop function public.resolve_join_code(text);
drop function public.respond_to_info_request(text);
drop function public.search_buildings(text);
drop function public.set_building_units(uuid, text[], text[]);
drop function public.submit_membership_application(uuid, uuid, uuid[], text, text, text, jsonb, text);
drop function public.update_my_profile(text, text, text);
drop function public.withdraw_application();
drop function app.my_building_ids();
drop function app.clean_labels(text[], integer);
drop function app.join_info(public.building);
drop function app.notify_building_admins(uuid, text, jsonb, text, uuid);
drop function app.record_acceptance(uuid, uuid, public.legal_doc_type, text, jsonb);

-- 2. Helpers no client needs to call. Writers such as notify and audit could
--    otherwise be invoked by anyone who reaches the database as anon or authenticated.
revoke execute on function
  app.audit(uuid, text, text, uuid, text, boolean),
  app.building_setting(uuid, text),
  app.current_legal_version(public.legal_doc_type),
  app.default_building_settings(),
  app.has_accepted_current(public.legal_doc_type, uuid),
  app.has_open_dispute_for_request(uuid),
  app.new_join_code(),
  app.normalize_il_mobile(text),
  app.notify(uuid, uuid, text, jsonb, text, uuid, text),
  app.recompute_reputation(uuid, uuid),
  app.require_terms(),
  app.require_user(),
  app.handle_auth_user(),
  app.append_only(),
  app.guard_assignment_approval(),
  app.guard_delivery_proof(),
  app.guard_final_status(),
  app.guard_listing_assignment(),
  app.guard_self_review(),
  app.set_updated_at(),
  app.update_completed_count(),
  app.update_reputation(),
  app.validate_offer(),
  app.validate_rating()
  from public, anon, authenticated;

-- 3. Foreign keys without an index on their leading column.
create index audit_log_actor_idx on public.audit_log(actor_id);
create index building_created_by_idx on public.building(created_by);
create index community_member_building_approver_idx on public.community_member(building_approved_by)
  where building_approved_by is not null;
create index community_member_apartment_approver_idx on public.community_member(apartment_approved_by)
  where apartment_approved_by is not null;
create index legal_acceptance_document_idx on public.legal_acceptance(document_id);
create index legal_acceptance_building_idx on public.legal_acceptance(building_id) where building_id is not null;
create index legal_document_created_by_idx on public.legal_document(created_by);
create index notification_building_idx on public.notification(building_id);

-- 4. One read policy for legal documents: current versions for everyone, all
--    versions for platform administrators.
drop policy legal_document_select_current on public.legal_document;
drop policy legal_document_select_all on public.legal_document;
create policy legal_document_select on public.legal_document for select to anon, authenticated
  using (is_current or app.is_platform_admin());
