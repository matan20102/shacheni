-- Security clean-up: legacy entry points are gone and helpers are closed to clients.
--   psql -v ON_ERROR_STOP=1 -f supabase/tests/security_performance_cleanup_test.sql

begin;

\ir kit.sql

select t.ok('legacy prototype RPCs are removed',
  not exists(select 1 from pg_proc p join pg_namespace n on n.oid = p.pronamespace where n.nspname = 'public'
    and p.proname in ('create_building', 'set_building_units', 'admin_decide_membership', 'admin_get_building',
      'admin_list_applications', 'submit_membership_application', 'withdraw_application', 'leave_building',
      'update_my_profile', 'get_my_access', 'get_join_info', 'resolve_join_code', 'search_buildings',
      'platform_list_buildings', 'respond_to_info_request', 'accept_building_agreement_and_activate',
      'get_current_legal_documents')));
select t.ok('the consent gate the app uses is still there',
  exists(select 1 from pg_proc where proname = 'my_pending_legal_documents')
  and exists(select 1 from pg_proc where proname = 'accept_legal_documents'));

select t.ok('clients cannot call writer helpers directly',
  not has_function_privilege('authenticated', 'app.notify(uuid, uuid, text, jsonb, text, uuid, text)', 'EXECUTE')
  and not has_function_privilege('anon', 'app.notify(uuid, uuid, text, jsonb, text, uuid, text)', 'EXECUTE')
  and not has_function_privilege('authenticated', 'app.audit(uuid, text, text, uuid, text, boolean)', 'EXECUTE')
  and not has_function_privilege('authenticated', 'app.recompute_reputation(uuid, uuid)', 'EXECUTE'));
select t.ok('helpers that read policies evaluate stay callable',
  has_function_privilege('authenticated', 'app.is_platform_admin()', 'EXECUTE')
  and has_function_privilege('anon', 'app.is_platform_admin()', 'EXECUTE')
  and has_function_privilege('authenticated', 'app.board_image_uploader(text)', 'EXECUTE'));
select t.ok('no client-callable function in app writes without its own checks',
  not exists(select 1 from pg_proc p join pg_namespace n on n.oid = p.pronamespace
    where n.nspname = 'app' and p.proname in ('notify', 'audit', 'record_acceptance', 'notify_building_admins')
      and has_function_privilege('authenticated', p.oid, 'EXECUTE')));

select t.ok('one read policy on legal_document',
  (select count(*) from pg_policies where schemaname = 'public' and tablename = 'legal_document' and cmd = 'SELECT') = 1);
select t.as_anon();
select t.ok('anon still reads current legal documents', t.count('select * from legal_document') > 0);
select t.ok('and only current ones', t.count('select * from legal_document where not is_current') = 0);

\ir report.sql

rollback;
