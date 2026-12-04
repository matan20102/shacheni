import 'package:flutter/material.dart';

import '../../data/building/building_repository.dart';
import '../../data/building/resident_directory_model.dart';
import '../../data/building/supabase_building_repository.dart';
import 'board_reports.dart';
import '../../l10n/l10n.dart';
import 'glass_widgets.dart';
import 'invite_qr.dart';

class BuildingManagementSheet extends StatelessWidget {
  const BuildingManagementSheet({
    super.key,
    required this.vm,
    required this.buildingId,
    required this.onLeave,
    required this.onArchive,
  });
  final BuildingViewModel vm;
  final String buildingId;
  final void Function(BuildContext, BuildingHome) onLeave, onArchive;
  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: vm,
    builder: (context, _) {
      final home = vm.homes.where((h) => h.id == buildingId).firstOrNull;
      if (home == null) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Text(context.l10n.residentsUnavailable),
        );
      }
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.residentsManageTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: Space.xl),
            GlassPanel(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    home.name,
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  if (home.address != home.name) Text(home.address),
                  const SizedBox(height: Space.s),
                  Text(
                    '${context.l10n.residentsApartment(home.apartment)}${home.householdName.isEmpty ? '' : ' · ${home.householdName}'}',
                  ),
                  const SizedBox(height: Space.s),
                  SoftTag(
                    home.isAdmin
                        ? context.l10n.residentsRoleBuildingAdmin
                        : context.l10n.residentsRoleResident,
                    icon: Icons.verified_user_outlined,
                  ),
                ],
              ),
            ),
            if (home.code.isNotEmpty) ...[
              const SizedBox(height: Space.l),
              InviteQrPanel(
                key: ValueKey('invite-qr-$buildingId'),
                name: home.name,
                code: home.code,
              ),
            ],
            const SizedBox(height: Space.xxl),
            ResidentDirectory(
              key: ValueKey(buildingId),
              vm: vm,
              buildingId: buildingId,
            ),
            if (home.isAdmin)
              BoardReportsPanel(
                key: ValueKey('reports-$buildingId'),
                vm: vm,
                buildingId: buildingId,
              ),
            const SizedBox(height: Space.xxl),
            OutlinedButton.icon(
              key: const Key('building-leave'),
              onPressed: vm.busy ? null : () => onLeave(context, home),
              icon: const Icon(Icons.exit_to_app_rounded),
              label: Text(context.l10n.menuLeaveBuilding),
            ),
            if (home.isAdmin) ...[
              const SizedBox(height: Space.m),
              TextButton.icon(
                key: const Key('building-archive'),
                onPressed: vm.busy ? null : () => onArchive(context, home),
                icon: const Icon(Icons.inventory_2_outlined),
                label: Text(context.l10n.menuArchiveBuilding),
              ),
              const SizedBox(height: Space.s),
              Text(
                context.l10n.residentsArchiveExplain,
                style: TextStyle(color: context.glass.muted),
              ),
            ],
          ],
        ),
      );
    },
  );
}

class ResidentDirectory extends StatefulWidget {
  const ResidentDirectory({
    super.key,
    required this.vm,
    required this.buildingId,
  });
  final BuildingViewModel vm;
  final String buildingId;
  @override
  State<ResidentDirectory> createState() => _ResidentDirectoryState();
}

class _ResidentDirectoryState extends State<ResidentDirectory> {
  late final model = ResidentDirectoryModel(widget.vm, widget.buildingId)
    ..load();
  @override
  void dispose() {
    model.dispose();
    super.dispose();
  }

  Future<void> person(ResidentMember member) async {
    final action = await showModalBottomSheet<String>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      builder: (ctx) {
        final admin = widget.vm.homes.any(
          (h) => h.id == widget.buildingId && h.isAdmin,
        );
        return SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(member.name, style: Theme.of(ctx).textTheme.headlineMedium),
              const SizedBox(height: Space.s),
              Text(
                '${ctx.l10n.residentsApartment(member.apartment)}${member.household.isEmpty ? '' : ' · ${member.household}'}',
              ),
              const SizedBox(height: Space.l),
              if (member.isApartmentAdmin)
                SoftTag(
                  ctx.l10n.residentsRoleApartmentAdmin,
                  icon: Icons.home_outlined,
                ),
              if (member.isAdmin)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: SoftTag(
                    ctx.l10n.residentsRoleBuildingAdmin,
                    icon: Icons.verified_user_outlined,
                  ),
                ),
              if (admin) ...[
                const SizedBox(height: Space.xxl),
                Text(
                  member.isAdmin
                      ? ctx.l10n.residentsDemoteExplain
                      : ctx.l10n.residentsPromoteExplain,
                ),
                const SizedBox(height: Space.l),
                FilledButton(
                  key: const Key('resident-change-role'),
                  onPressed: () =>
                      Navigator.pop(ctx, member.isAdmin ? 'demote' : 'promote'),
                  child: Text(
                    member.isAdmin
                        ? ctx.l10n.residentsDemote
                        : ctx.l10n.residentsPromote,
                  ),
                ),
                if (!member.mine && !member.isAdmin) ...[
                  const SizedBox(height: Space.s),
                  TextButton.icon(
                    key: const Key('resident-remove'),
                    onPressed: () => Navigator.pop(ctx, 'remove'),
                    style: TextButton.styleFrom(
                      foregroundColor: context.glass.error,
                    ),
                    icon: const Icon(Icons.person_remove_outlined),
                    label: Text(ctx.l10n.residentsRemove),
                  ),
                ],
              ],
            ],
          ),
        );
      },
    );
    if (action == null || !mounted) return;
    final promote = action == 'promote';
    final remove = action == 'remove';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          remove
              ? ctx.l10n.residentsRemoveConfirmTitle(member.name)
              : promote
              ? ctx.l10n.residentsPromoteConfirmTitle(member.name)
              : ctx.l10n.residentsDemoteConfirmTitle(member.name),
        ),
        content: Text(
          remove
              ? ctx.l10n.residentsRemoveConfirmBody
              : ctx.l10n.residentsRoleConfirmBody,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.commonCancel),
          ),
          FilledButton(
            key: const Key('resident-confirm-role'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              remove
                  ? ctx.l10n.residentsRemove
                  : ctx.l10n.residentsConfirmChange,
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    if (remove) {
      await model.remove(member);
    } else {
      await model.changeRole(member, promote);
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: model,
    builder: (context, _) {
      final groups = <String, List<ResidentMember>>{};
      for (final member in model.members) {
        (groups[member.apartment] ??= []).add(member);
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            context.l10n.residentsTitle,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: Space.xs),
          Text(
            context.l10n.residentsSortedExplain,
            style: TextStyle(color: context.glass.muted, fontSize: 12),
          ),
          const SizedBox(height: Space.l),
          if (model.loading || model.saving) const LinearProgressIndicator(),
          if (model.error != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    buildingErrorMessage(model.error!),
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.error,
                    ),
                  ),
                  TextButton(
                    onPressed: model.saving ? null : model.load,
                    child: Text(context.l10n.commonRetry),
                  ),
                ],
              ),
            ),
          for (final entry in groups.entries)
            Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: GlassPanel(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      context.l10n.residentsApartment(entry.key),
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: context.glass.accent,
                      ),
                    ),
                    for (final member in entry.value)
                      ListTile(
                        key: ValueKey('resident-${member.id}'),
                        contentPadding: EdgeInsets.zero,
                        leading: CircleAvatar(
                          backgroundColor: context.glass.chip,
                          child: Text(
                            member.name.isEmpty
                                ? context.l10n.residentsAvatarFallback
                                : member.name.characters.first,
                          ),
                        ),
                        title: Text(
                          member.mine
                              ? context.l10n.residentsNameMine(member.name)
                              : member.name,
                        ),
                        subtitle: member.isApartmentAdmin || member.isAdmin
                            ? Text(
                                [
                                  if (member.isApartmentAdmin)
                                    context.l10n.residentsRoleApartmentAdmin,
                                  if (member.isAdmin)
                                    context.l10n.residentsRoleBuildingAdmin,
                                ].join(' · '),
                              )
                            : null,
                        trailing: const Icon(
                          Icons.chevron_left_rounded,
                          size: 18,
                        ),
                        onTap: model.saving ? null : () => person(member),
                      ),
                  ],
                ),
              ),
            ),
          if (!model.loading && model.error == null && model.members.isEmpty)
            Text(context.l10n.residentsEmpty),
        ],
      );
    },
  );
}
