# Shacheni — database (Supabase / PostgreSQL)

Implements the schema in [`docs/PRD-data-security-architecture.md`](../docs/PRD-data-security-architecture.md) §9 and §12.
Schema changes happen **only** through the migration files here, never by editing in the dashboard.

| File | Contents |
|---|---|
| `migrations/…100000_core_schema.sql` | enums, 26 tables, composite FKs (BR-J4), double-booking exclusion constraints (BR-D1/D2), unique rules, indexes |
| `migrations/…100100_helpers_and_triggers.sql` | `app.*` role helpers (`is_resident`, `is_building_admin`, …), triggers: self-review (BR-A6), assignment/listing guards, offer/rating validation, reputation, immutability, append-only, door-delivery proof (BR-E10), profile bootstrap |
| `migrations/…100200_rls.sql` | default-deny RLS, read-only grants (no client DML except own device tokens) |
| `migrations/…100300_storage.sql` | private buckets `avatars`, `delivery-proofs` + policies |
| `migrations/…100400_legal.sql` | legal TODO placeholders (5 types × he/en), `publish_legal_document`, `get_current_legal_documents` |
| `migrations/…090000_sign_in.sql` | Google sign-in: profile name from Google, consent gate (`my_pending_legal_documents`, `accept_legal_documents`), `update_my_profile` (phone → +972, unique) |
| `migrations/…120000_membership_withdrawn.sql` | adds the `withdrawn` status (own file: a new enum value can't be used in the transaction that adds it) |
| `migrations/…120100_join_flow.sql` | `get_my_access` (what the app routes on), building setup (`create_building`, `set_building_units`, `accept_building_agreement_and_activate`), join (`resolve_join_code` rate-limited, `submit_membership_application`, `withdraw_application`, `respond_to_info_request`), admin (`admin_list_applications`, `admin_decide_membership`, `admin_get_building`, `platform_list_buildings`) |
| `migrations/…150000_join_search.sql` | find a building by name / address (F37): `search_buildings` (30/hour), `get_join_info`; join-code attempts and searches counted separately |
| `migrations/…160000_membership_left.sql`, `…160100_leave_building.sql` | `leave_building` (moving out): blocked during active bookings/deliveries/payments; ends parking assignments, cancels open listings/requests/offers; then the user can join another building |
| `tests/schema_test.sql` | 83 checks: constraints, triggers, RLS per role (applicant / resident / other building / admin / anon), storage policies |
| `tests/sign_in_test.sql` | 26 checks for the sign-in migration |
| `tests/kit.sql`, `tests/report.sql` | shared assertion helpers (included by every `*_test.sql`) |

The first prototype's RPCs from `legal`, `sign_in`, `join_flow`, `join_search` and `leave_building` (everything except `publish_legal_document`, `my_pending_legal_documents` and `accept_legal_documents`) were removed in `20261204150000_security_performance_cleanup.sql`; their tables remain.

`20261206120000_review_fixes.sql` closes direct reads of `board_post`, `board_reply` and
`board_reaction` (a deleted reply was still readable over the REST API; the app reads the
board only through `ba_*`), lets `ba_leave` share the detach that frees parking the leaver
had booked, limits posts to 30 a day and replies to 100 an hour (`RATE_LIMITED`), reads
the board in one pass, drops the building-row lock from `ba_committee`, adds
`board_version` (the building's change counter) to each home in `ba_state` so the app can
skip an unchanged board, and draws join codes from `gen_random_uuid()` instead of
`random()`. Its checks are in `tests/review_fixes_test.sql`.


**Not built yet:** the parking / package / payment RPCs, the views (`public_profile_v`, admin views), `pg_cron` ticks, Edge Functions. They come flow by flow; next is parking.

## Building-management experience (new product)

`migrations/20261013093248_building_management.sql` adds a separate membership and
board module while reusing existing profile/building/apartment identities. It was
applied to the dev project. Existing buildings/memberships are not automatically
enrolled. Create a new building through `ba_create`; this atomically grants the
creator separate building-admin, committee, and apartment-admin roles.

New RPCs: `ba_state`, `ba_create`, `ba_resolve`, `ba_join`, `ba_approve`,
`ba_withdraw`, `ba_board`, `ba_publish`, `ba_post_action`. Public RPCs are security
invokers; checked implementations are in private `app`. The new tables are
read-only to authenticated clients under RLS, with no anonymous privileges.
Existing apartments need both building and apartment approval; approval locks the
building and apartment before choosing the first apartment admin.

`tests/building_management_test.sql` adds 48 checks, including both approval
orders, two applicants to a new apartment, authorization, metadata spoofing,
cross-building reads/writes, direct-DML denial and closed/deleted posts.

The household and apartment-detail migrations add `community_household`,
`community_apartment`, `ba_create_home_v2`, `ba_apartment_status`, `ba_apply_home`
and `ba_set_household`. Apartment numbers are numeric in the new API and unique
per building; entrances are optional metadata. Lookup discloses only existence
and manager status. A proposed name is staged on a new-home request and committed
only when its first manager is approved. Existing names cannot be replaced by a
join request, including two requests competing to open the same home.

All 438 SQL checks pass locally. The resident/platform-console suite also passes 58 checks
against the hosted project inside a rolled-back transaction. The account/lifecycle suite passes 46 checks
against the hosted project inside a rolled-back transaction. The explicit, idempotent development fixture in
`fixtures/check_building.sql` creates the marked CHECK building and three
credential-free test identities. It is never applied automatically with schema
migrations. See [the testing guide](../docs/check-building-testing.md).

All SQL suites can also run without a PostgreSQL install or Docker:

```bash
cd supabase/tests/local/pglite
npm ci
npm test
```

This adapter expands the existing `psql` include directives and runs the same
migrations and tests in an isolated PostgreSQL/WASM instance. The pinned PGlite
version uses PostgreSQL 18.6; the Supabase dev project uses PostgreSQL 17. It does
not validate true concurrent transactions or substitute for load testing.

## Run the tests locally (no Docker)

Needs any local PostgreSQL 17 server. `tests/local/supabase_stub.sql` fakes the Supabase pieces the migrations use (`auth.users`, `auth.uid()`, `storage.*`, roles):

```bash
PGBIN="/path/to/pgsql/bin" PGPORT=5432 supabase/tests/local/run_tests.sh
```

The script rebuilds a throwaway `shacheni_test` database from the migrations, then runs every `tests/*_test.sql` (each inside a rolled-back transaction).

## Conventions

`20261015105958_membership_approval_updates.sql` extends `ba_state` with unread
acceptance updates for the caller's currently approved memberships. The new
`ba_read_approval_updates(uuid[])` marks only the caller's acceptance updates
as read; direct notification UPDATE stays denied. Outgoing pending requests
are status items, not unread updates. Eighteen SQL checks cover consent,
partial versus full approval, user isolation and persistent acknowledgement.

- Errors that the app must handle are raised with a stable code as the message (`SELF_REVIEW_FORBIDDEN`, `NOT_SPACE_HOLDER`, `PROOF_REQUIRED`, …). Constraint errors use SQLSTATE: `23P01` = slot taken, `23505` = duplicate.
- Every function: `security definer` only when needed, `set search_path = ''`, schema-qualified names.
- The app ships only the **publishable** key. The service-role key and DB password never go in the app or in git.

## Deploy to the dev project

Linked once with `supabase link --project-ref ncsxflfhnezkzxavkdhp`. After adding a migration:

```powershell
$env:Path = "C:\src\supabase;" + $env:Path
supabase db push --dry-run   # lists the migrations that are not applied yet
supabase db push
```

## One-time: make yourself the platform admin

After your first Google sign-in, in the dashboard's SQL Editor (replace the email):

```sql
insert into public.platform_admin (user_id)
select id from auth.users where email = 'you@gmail.com';
```
