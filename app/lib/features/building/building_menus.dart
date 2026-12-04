part of 'building_app.dart';

// Building picker, profile, building info and lifecycle actions, creation.
extension _BuildingMenus on _BuildingExperienceState {
  void _chooseBuilding() => _sheet(
    (ctx) => ListenableBuilder(
      listenable: vm,
      builder: (context, _) => SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              context.l10n.menuMyBuildings,
              style: Theme.of(ctx).textTheme.headlineMedium,
            ),
            const SizedBox(height: Space.s),
            Text(
              context.l10n.menuMyBuildingsExplain,
              style: TextStyle(color: context.glass.muted),
            ),
            const SizedBox(height: Space.xl),
            for (final home in vm.homes)
              Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: GlassPanel(
                  padding: EdgeInsets.zero,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ListTile(
                        leading: Icon(
                          Icons.apartment_rounded,
                          color: context.glass.accent,
                        ),
                        title: Text(home.name),
                        subtitle: Text(
                          '${home.address} · ${_apartmentLabel(home)}',
                        ),
                        trailing: home.id == vm.active?.id
                            ? Icon(
                                Icons.check_circle_rounded,
                                color: context.glass.accent,
                              )
                            : null,
                        onTap: () {
                          unawaited(
                            _perform(() => vm.select(home.id), refresh: false),
                          );
                          Navigator.pop(ctx);
                        },
                      ),
                      Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: TextButton.icon(
                          key: ValueKey('building-info-${home.id}'),
                          onPressed: () {
                            Navigator.pop(ctx);
                            _buildingInfo(home.id);
                          },
                          icon: const Icon(
                            Icons.info_outline_rounded,
                            size: 18,
                          ),
                          label: Text(context.l10n.residentsManageTitle),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: Space.m),
            FilledButton.icon(
              onPressed: () {
                Navigator.pop(ctx);
                _create();
              },
              icon: const Icon(Icons.add_home_outlined),
              label: Text(context.l10n.menuCreateBuilding),
            ),
            const SizedBox(height: Space.s),
            TextButton.icon(
              onPressed: () {
                Navigator.pop(ctx);
                _join();
              },
              icon: const Icon(Icons.link_rounded),
              label: Text(context.l10n.menuJoinWithCode),
            ),
            if ((vm.active?.code ?? '').isNotEmpty) ...[
              SectionTitle(context.l10n.menuInviteTitle),
              GlassPanel(
                child: Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.l10n.menuJoinCodeLabel,
                            style: TextStyle(
                              fontSize: 12,
                              color: context.glass.muted,
                            ),
                          ),
                          // The copy button next to it serves screen readers.
                          Semantics(
                            label: context.l10n.menuCodeSemantics(
                              vm.active!.code,
                            ),
                            excludeSemantics: true,
                            child: SelectableText(
                              vm.active!.code,
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                                color: context.glass.accent,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        final copied = context.l10n.menuCodeCopied;
                        await Clipboard.setData(
                          ClipboardData(text: vm.active!.code),
                        );
                        if (mounted) _message(copied);
                      },
                      tooltip: context.l10n.menuCopyCode,
                      icon: const Icon(Icons.copy_outlined),
                    ),
                  ],
                ),
              ),
              Wrap(
                spacing: 8,
                children: [
                  TextButton.icon(
                    key: const Key('building-invite-copy'),
                    onPressed: () async {
                      final home = vm.active!;
                      final l10n = context.l10n;
                      await Clipboard.setData(
                        ClipboardData(
                          text: l10n.menuInviteMessage(
                            home.name,
                            l10n.appName,
                            inviteLink(home.code),
                            home.code,
                          ),
                        ),
                      );
                      if (mounted) {
                        _message(l10n.menuInviteCopied);
                      }
                    },
                    icon: const Icon(Icons.link_rounded, size: 18),
                    label: Text(context.l10n.menuCopyInvite),
                  ),
                  TextButton.icon(
                    key: const Key('building-invite-qr'),
                    onPressed: () => showInvitePoster(
                      context,
                      name: vm.active!.name,
                      code: vm.active!.code,
                    ),
                    icon: const Icon(Icons.qr_code_2_rounded, size: 18),
                    label: Text(context.l10n.menuLobbyQr),
                  ),
                  if (vm.active!.isAdmin)
                    TextButton.icon(
                      key: const Key('building-code-rotate'),
                      onPressed: vm.busy ? null : () => _rotateCode(vm.active!),
                      icon: const Icon(Icons.autorenew_rounded, size: 18),
                      label: Text(context.l10n.menuRotateCode),
                    ),
                ],
              ),
              const SizedBox(height: Space.m),
              Text(
                vm.live
                    ? context.l10n.menuCodeExplainLive
                    : context.l10n.menuCodeExplainDemo,
                style: TextStyle(fontSize: 12, color: context.glass.muted),
              ),
            ],
          ],
        ),
      ),
    ),
  );

  void _profile() => _sheet(
    (ctx) => ProfileEditor(
      profile: vm.repository.profile,
      onSave: (name, phone) async {
        await vm.run(() => vm.repository.updateProfile(name, phone));
        if (ctx.mounted) Navigator.pop(ctx);
      },
      onDelete: widget.onSignOut == null ? null : () => _deleteAccount(ctx),
    ),
  );

  void _buildingInfo(String buildingId) {
    _sheet(
      (ctx) => BuildingManagementSheet(
        vm: vm,
        buildingId: buildingId,
        onLeave: (context, home) => _lifecycle(context, home, archive: false),
        onArchive: (context, home) => _lifecycle(context, home, archive: true),
      ),
    );
  }

  void _platformConsole() {
    final repository = vm.repository.platform;
    if (!vm.repository.isPlatformAdmin || repository == null) return;
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) =>
            PlatformConsole(repository: repository, onChanged: vm.synchronize),
      ),
    );
  }

  Future<void> _lifecycle(
    BuildContext sheet,
    BuildingHome home, {
    required bool archive,
  }) async {
    final confirmed = await showDialog<bool>(
      context: sheet,
      builder: (ctx) => AlertDialog(
        title: Text(
          archive
              ? ctx.l10n.menuArchiveConfirmTitle
              : ctx.l10n.menuLeaveConfirmTitle,
        ),
        content: Text(
          archive
              ? ctx.l10n.menuArchiveConfirmBody(home.name)
              : ctx.l10n.menuLeaveConfirmBody(home.name),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.commonCancel),
          ),
          FilledButton(
            key: const Key('building-lifecycle-confirm'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              archive
                  ? ctx.l10n.menuArchiveBuilding
                  : ctx.l10n.menuLeaveBuilding,
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted || !sheet.mounted) return;
    try {
      await vm.run(
        () => archive ? vm.repository.archive(home) : vm.repository.leave(home),
      );
    } catch (error) {
      if (!sheet.mounted) return;
      await showDialog<void>(
        context: sheet,
        builder: (ctx) => AlertDialog(
          title: Text(ctx.l10n.menuActionFailed),
          content: Text(buildingErrorMessage(error)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(ctx.l10n.menuGotIt),
            ),
          ],
        ),
      );
      return;
    }
    if (mounted && sheet.mounted) {
      Navigator.pop(sheet);
      vm.navigate(0);
      _message(archive ? context.l10n.menuArchived : context.l10n.menuLeft);
    }
  }

  void _create() => _sheet(
    (ctx) => _BuildingForm(
      onSave: (name, address, apartment, householdName) async {
        // Keep the existing RPC compatible; new buildings have no entrance division.
        await vm.create(
          name,
          address,
          apartment,
          1,
          householdName: householdName,
        );
        if (!ctx.mounted || !mounted) return;
        Navigator.pop(ctx);
      },
    ),
  );

  void _editHousehold() {
    final home = vm.active;
    if (home == null || !home.isApartmentAdmin) return;
    _sheet(
      (ctx) => _HouseholdForm(
        initialName: home.householdName,
        onSave: (name) async {
          await vm.run(() => vm.repository.setHousehold(home, name));
          if (ctx.mounted) Navigator.pop(ctx);
        },
      ),
    );
  }

  Future<void> _rotateCode(BuildingHome home) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.menuRotateConfirmTitle),
        content: Text(ctx.l10n.menuRotateConfirmBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.commonCancel),
          ),
          FilledButton(
            key: const Key('building-code-rotate-confirm'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.l10n.menuRotateCode),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final changed = await _perform(() => vm.repository.rotateCode(home));
    if (changed && mounted) _message(context.l10n.menuCodeRotated);
  }

  Future<void> _deleteAccount(BuildContext sheet) async {
    final confirmed = await showDialog<bool>(
      context: sheet,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.menuDeleteAccountTitle),
        content: Text(ctx.l10n.menuDeleteAccountBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.commonCancel),
          ),
          FilledButton(
            key: const Key('account-delete-confirm'),
            style: FilledButton.styleFrom(backgroundColor: context.glass.error),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.l10n.menuDeleteAccount),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted || !sheet.mounted) return;
    try {
      await vm.run(() => vm.repository.deleteAccount(), refresh: false);
    } catch (error) {
      if (!sheet.mounted) return;
      await showDialog<void>(
        context: sheet,
        builder: (ctx) => AlertDialog(
          title: Text(ctx.l10n.menuDeleteAccountFailed),
          content: Text(buildingErrorMessage(error)),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: Text(ctx.l10n.menuGotIt),
            ),
          ],
        ),
      );
      return;
    }
    if (sheet.mounted) Navigator.pop(sheet);
    // The server already ended every session; this clears the device.
    await _perform(() => widget.onSignOut?.call(), refresh: false);
  }
}

class _HouseholdForm extends StatefulWidget {
  const _HouseholdForm({required this.initialName, required this.onSave});
  final String initialName;
  final Future<void> Function(String) onSave;
  @override
  State<_HouseholdForm> createState() => _HouseholdFormState();
}

class _HouseholdFormState extends State<_HouseholdForm>
    with _AsyncForm<_HouseholdForm> {
  late final name = TextEditingController(text: widget.initialName);
  @override
  void dispose() {
    name.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          context.l10n.menuHouseholdTitle,
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: Space.s),
        Text(
          context.l10n.menuHouseholdExplain,
          style: TextStyle(color: context.glass.muted),
        ),
        const SizedBox(height: Space.xl),
        TextField(
          key: const Key('household-name'),
          controller: name,
          maxLength: 60,
          decoration: InputDecoration(
            labelText: context.l10n.menuHouseholdLabel,
          ),
        ),
        if (submitError != null)
          Text(submitError!, style: TextStyle(color: context.glass.error)),
        const SizedBox(height: Space.m),
        FilledButton(
          onPressed: submitting
              ? null
              : () => submit(() => widget.onSave(name.text)),
          child: Text(
            submitting
                ? context.l10n.commonSaving
                : context.l10n.menuHouseholdSave,
          ),
        ),
      ],
    ),
  );
}

class _BuildingForm extends StatefulWidget {
  const _BuildingForm({required this.onSave});
  final Future<void> Function(String, String, String, String) onSave;
  @override
  State<_BuildingForm> createState() => _BuildingFormState();
}

class _BuildingFormState extends State<_BuildingForm>
    with _AsyncForm<_BuildingForm> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController(),
      address = TextEditingController(),
      apartment = TextEditingController(),
      householdName = TextEditingController();
  @override
  void dispose() {
    name.dispose();
    address.dispose();
    apartment.dispose();
    householdName.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
    child: Form(
      key: form,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Eyebrow(context.l10n.menuCreateEyebrow(context.l10n.appName)),
          const SizedBox(height: Space.s),
          Text(
            context.l10n.menuCreateTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: Space.s),
          Text(
            context.l10n.menuCreateExplain,
            style: TextStyle(color: context.glass.muted),
          ),
          const SizedBox(height: Space.xxl),
          AddressPicker(onChanged: (value) => address.text = value),
          const SizedBox(height: Space.l),
          _field(
            name,
            context.l10n.menuBuildingNameLabel,
            context.l10n.menuBuildingNameHint,
            required: false,
            maxLength: 100,
            key: const Key('building-name'),
          ),
          const SizedBox(height: Space.l),
          _apartmentField(apartment, key: const Key('building-apartment')),
          const SizedBox(height: Space.l),
          _field(
            householdName,
            context.l10n.menuHouseholdNameLabel,
            context.l10n.menuHouseholdNameHint,
            required: false,
            maxLength: 60,
            key: const Key('building-household-name'),
          ),
          const SizedBox(height: Space.xxl),
          if (submitError != null)
            Text(submitError!, style: TextStyle(color: context.glass.error)),
          GlassPanel(
            child: _FeatureLine(
              Icons.verified_user_outlined,
              context.l10n.menuFirstAdminTitle,
              context.l10n.menuFirstAdminBody,
            ),
          ),
          const SizedBox(height: Space.xxl),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              key: const Key('building-create-submit'),
              onPressed: submitting
                  ? null
                  : () {
                      if (form.currentState!.validate()) {
                        submit(
                          () => widget.onSave(
                            name.text,
                            address.text,
                            normalizeApartment(apartment.text),
                            householdName.text,
                          ),
                        );
                      }
                    },
              child: Text(
                submitting
                    ? context.l10n.menuCreating
                    : context.l10n.menuCreateSubmit,
              ),
            ),
          ),
        ],
      ),
    ),
  );
}
