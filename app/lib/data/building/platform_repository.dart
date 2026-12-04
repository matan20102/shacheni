import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../l10n/l10n.dart';

enum ConsoleSection {
  users,
  buildings,
  applications,
  audit;

  String get label => switch (this) {
    users => tr.platformSectionUsers,
    buildings => tr.platformSectionBuildings,
    applications => tr.platformSectionApplications,
    audit => tr.platformSectionAudit,
  };
}

enum ConsoleAction {
  archive,
  restore,
  approveBuilding;

  String get label => switch (this) {
    archive => tr.platformActionArchive,
    restore => tr.platformActionRestore,
    approveBuilding => tr.platformActionApproveBuilding,
  };
  String get wire => this == approveBuilding ? 'approve_building' : name;
}

@immutable
class ConsoleItem {
  const ConsoleItem(
    this.id,
    this.title,
    this.subtitle,
    this.fields,
    this.actions,
  );
  final String id, title, subtitle;
  final Map<String, String> fields;
  final List<ConsoleAction> actions;

  factory ConsoleItem.fromJson(ConsoleSection section, Map<String, dynamic> j) {
    String value(String key) => '${j[key] ?? ''}';
    return switch (section) {
      ConsoleSection.users => ConsoleItem(
        value('id'),
        value('name'),
        value('email'),
        {
          tr.platformFieldPhone: value('phone'),
          tr.platformFieldActiveBuildings: value('homes'),
          tr.platformFieldPermission: j['is_admin'] == true
              ? tr.platformRolePlatformAdmin
              : tr.platformRoleUser,
        },
        const [],
      ),
      ConsoleSection.buildings => ConsoleItem(
        value('id'),
        value('name'),
        value('address'),
        {
          tr.platformFieldStatus: j['archived'] == true
              ? tr.platformStatusArchived
              : j['status'] == 'active'
              ? tr.platformStatusActive
              : tr.platformStatusInactive,
          tr.platformFieldResidents: value('residents'),
          tr.platformFieldPendingRequests: value('pending'),
          if (j['has_admin'] != true)
            tr.platformFieldManagement: tr.platformNoBuildingAdmin,
        },
        [
          if (j['status'] == 'active') ConsoleAction.archive,
          if (j['archived'] == true && j['has_admin'] == true)
            ConsoleAction.restore,
        ],
      ),
      ConsoleSection.applications => ConsoleItem(
        value('id'),
        value('name'),
        tr.platformApplicationSubtitle(value('building'), value('apartment')),
        {
          tr.platformFieldBuildingApproval: j['building_approved'] == true
              ? tr.platformApprovalReceived
              : tr.platformApprovalPending,
          tr.platformFieldApartmentApproval: j['needs_apartment'] != true
              ? tr.platformApartmentApprovalNotNeeded
              : j['apartment_approved'] == true
              ? tr.platformApprovalReceived
              : tr.platformApprovalPendingApartmentAdmin,
        },
        [if (j['building_approved'] != true) ConsoleAction.approveBuilding],
      ),
      ConsoleSection.audit => ConsoleItem(
        value('id'),
        auditLabel(value('action')),
        value('actor'),
        {
          tr.platformFieldBuilding: value('building'),
          tr.platformFieldReason: value('note'),
          tr.platformFieldTime: value('created_at'),
          tr.platformFieldTargetId: value('target_id'),
        },
        const [],
      ),
    };
  }
}

String auditLabel(String action) => switch (action) {
  'community.join' => tr.platformAuditJoin,
  'community.leave' => tr.platformAuditLeave,
  'community.approve_building' => tr.platformAuditApproveBuilding,
  'community.approve_apartment' => tr.platformAuditApproveApartment,
  'community.archive' => tr.platformAuditArchive,
  'community.profile_updated' => tr.platformAuditProfileUpdated,
  'community.building_admin_granted' => tr.platformAuditBuildingAdminGranted,
  'community.building_admin_revoked' => tr.platformAuditBuildingAdminRevoked,
  'community.console_archive' => tr.platformAuditConsoleArchive,
  'community.console_restore' => tr.platformAuditConsoleRestore,
  'community.console_approve_building' =>
    tr.platformAuditConsoleApproveBuilding,
  'community.platform_admin_granted' => tr.platformAuditPlatformAdminGranted,
  'community.apartment_admin_succession' =>
    tr.platformAuditApartmentAdminSuccession,
  _ => tr.platformAuditOther(action),
};

class ConsolePage {
  const ConsolePage(this.items, {this.hasMore = false});
  final List<ConsoleItem> items;
  final bool hasMore;
}

abstract class PlatformRepository {
  Future<ConsolePage> load(ConsoleSection section, String query, int offset);
  Future<void> act(ConsoleAction action, String id, String note);
}

class SupabasePlatformRepository implements PlatformRepository {
  SupabasePlatformRepository(this.client);
  final SupabaseClient client;
  @override
  Future<ConsolePage> load(
    ConsoleSection section,
    String query,
    int offset,
  ) async {
    final j = await client.rpc(
      'ba_console',
      params: {
        'p_kind': section.name,
        'p_query': query.trim(),
        'p_offset': offset,
      },
    ) as Map<String, dynamic>;
    return ConsolePage(
      List.unmodifiable(
        (j['items'] as List)
            .take(25)
            .map(
              (row) =>
                  ConsoleItem.fromJson(section, row as Map<String, dynamic>),
            ),
      ),
      hasMore: j['has_more'] == true,
    );
  }

  @override
  Future<void> act(ConsoleAction action, String id, String note) => client.rpc(
    'ba_console_action',
    params: {'p_action': action.wire, 'p_id': id, 'p_note': note.trim()},
  );
}

class ConsoleViewModel extends ChangeNotifier {
  ConsoleViewModel(this.repository);
  final PlatformRepository repository;
  ConsoleSection section = ConsoleSection.users;
  List<ConsoleItem> items = const [];
  String query = '';
  int offset = 0, _generation = 0;
  bool loading = false, saving = false, hasMore = false, _disposed = false;
  Object? error;
  void _notify() {
    if (!_disposed) notifyListeners();
  }

  Future<void> load({
    ConsoleSection? nextSection,
    String? search,
    int? nextOffset,
  }) async {
    if (nextSection != null) section = nextSection;
    if (search != null) query = search;
    offset = nextOffset ?? 0;
    final generation = ++_generation;
    items = const [];
    hasMore = false;
    loading = true;
    error = null;
    _notify();
    try {
      final result = await repository.load(section, query, offset);
      if (_disposed || generation != _generation) return;
      items = result.items;
      hasMore = result.hasMore;
    } catch (e) {
      if (generation == _generation) error = e;
    } finally {
      if (generation == _generation) {
        loading = false;
        _notify();
      }
    }
  }

  Future<void> act(ConsoleAction action, ConsoleItem item, String note) async {
    if (saving) return;
    saving = true;
    _notify();
    try {
      await repository.act(action, item.id, note);
      await load(nextOffset: offset);
    } finally {
      saving = false;
      _notify();
    }
  }

  @override
  void dispose() {
    _disposed = true;
    _generation++;
    super.dispose();
  }
}
