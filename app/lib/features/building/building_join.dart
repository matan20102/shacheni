part of 'building_app.dart';

// Joining a building, join requests and approvals, and the updates sheet.
extension _JoinRequests on _BuildingExperienceState {
  void _join({String? code}) => _sheet(
    (ctx) => _JoinForm(
      repository: vm.repository,
      initialCode: code,
      onApply: (home, apartment, floor, householdName) async {
        await vm.run(() async {
          await vm.repository.apply(
            home,
            apartment,
            floor: floor,
            householdName: householdName,
          );
        }, refresh: false); // apply() already reloads the application state.
        if (!ctx.mounted || !mounted) return;
        Navigator.pop(ctx);
        _message(context.l10n.joinRequestSent);
      },
    ),
  );

  void _applications() {
    final updates = <ApprovalUpdate>[];
    final queuedReadIds = <String>{};
    final notes = <BuildingUpdate>[];
    final queuedNoteIds = <String>{};
    unawaited(
      _sheet(
        (ctx) => ListenableBuilder(
          listenable: vm,
          builder: (context, _) {
            for (final update in vm.approvalUpdates) {
              if (!updates.any((shown) => shown.id == update.id)) {
                updates.add(update);
              }
            }
            final unreadIds = vm.approvalUpdates
                .where((update) => !queuedReadIds.contains(update.id))
                .map((update) => update.id)
                .toList();
            if (unreadIds.isNotEmpty) {
              queuedReadIds.addAll(unreadIds);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!ctx.mounted) return;
                unawaited(
                  _perform(() => vm.repository.readApprovalUpdates(unreadIds)),
                );
              });
            }
            // Updates stay on screen while the sheet is open, and are marked
            // read once, the same way accepted requests are.
            for (final note in vm.updates) {
              if (!notes.any((shown) => shown.id == note.id)) notes.add(note);
            }
            final unreadNotes = vm.updates
                .where((note) => !queuedNoteIds.contains(note.id))
                .map((note) => note.id)
                .toList();
            if (unreadNotes.isNotEmpty) {
              queuedNoteIds.addAll(unreadNotes);
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!ctx.mounted) return;
                unawaited(
                  _perform(() => vm.repository.readUpdates(unreadNotes)),
                );
              });
            }
            return SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    context.l10n.joinUpdatesTitle,
                    style: Theme.of(ctx).textTheme.headlineMedium,
                  ),
                  const SizedBox(height: Space.s),
                  Text(
                    context.l10n.joinUpdatesIntro,
                    style: TextStyle(color: context.glass.muted),
                  ),
                  const SizedBox(height: Space.xl),
                  if (updates.isEmpty &&
                      notes.isEmpty &&
                      vm.pending.isEmpty &&
                      vm.inbox.isEmpty)
                    GlassPanel(
                      child: _FeatureLine(
                        Icons.check_circle_outline,
                        context.l10n.joinUpToDateTitle,
                        context.l10n.joinUpToDateBody,
                      ),
                    ),
                  for (final update in updates) ...[
                    GlassPanel(
                      key: ValueKey('approval-update-${update.id}'),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _FeatureLine(
                            Icons.check_circle_outline,
                            context.l10n.joinAcceptedTitle,
                            context.l10n.joinAcceptedBody(update.buildingName),
                          ),
                          const SizedBox(height: Space.m),
                          TextButton.icon(
                            onPressed: vm.busy
                                ? null
                                : () {
                                    Navigator.pop(ctx);
                                    unawaited(
                                      _perform(
                                        () => vm.select(update.buildingId),
                                        refresh: false,
                                      ),
                                    );
                                  },
                            icon: const Icon(Icons.home_outlined),
                            label: Text(context.l10n.joinOpenBuilding),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: Space.m),
                  ],
                  for (final note in notes) ...[
                    GlassPanel(
                      key: ValueKey('building-update-${note.id}'),
                      child: Builder(
                        builder: (_) {
                          final view = _updateText(note);
                          final line = _FeatureLine(
                            view.icon,
                            view.title,
                            view.body,
                          );
                          if (!note.type.startsWith('committee.inquiry')) {
                            return line;
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              line,
                              const SizedBox(height: Space.m),
                              TextButton.icon(
                                key: ValueKey('update-inquiries-${note.id}'),
                                onPressed: vm.busy
                                    ? null
                                    : () {
                                        Navigator.pop(ctx);
                                        unawaited(_openInquiries(note));
                                      },
                                icon: const Icon(Icons.forum_outlined),
                                label: Text(context.l10n.joinToInquiries),
                              ),
                            ],
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: Space.m),
                  ],
                  if (vm.pending.isNotEmpty)
                    SectionTitle(context.l10n.joinMyRequests),
                  for (final application in [...vm.pending, ...vm.inbox]) ...[
                    _pendingCard(application),
                    const SizedBox(height: Space.m),
                    if (!vm.live)
                      SoftTag(
                        context.l10n.joinDemoAdminsTag,
                        icon: Icons.science_outlined,
                      ),
                    const SizedBox(height: Space.s),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        if (!application.buildingApproved &&
                            (!vm.live || application.canApproveBuilding))
                          OutlinedButton(
                            onPressed: vm.busy
                                ? null
                                : () => _approve(application, true),
                            child: Text(
                              vm.live
                                  ? context.l10n.joinApproveBuilding
                                  : context.l10n.joinDemoApproveBuilding,
                            ),
                          ),
                        if (application.apartmentHasAdmin &&
                            !application.apartmentApproved &&
                            (!vm.live || application.canApproveApartment))
                          OutlinedButton(
                            onPressed: vm.busy
                                ? null
                                : () => _approve(application, false),
                            child: Text(
                              vm.live
                                  ? context.l10n.joinApproveApartment
                                  : context.l10n.joinDemoApproveApartment,
                            ),
                          ),
                      ],
                    ),
                    if (application.mine)
                      TextButton(
                        onPressed: vm.busy
                            ? null
                            : () => _perform(
                                () => vm.repository.withdraw(application.id),
                              ),
                        child: Text(context.l10n.joinWithdraw),
                      )
                    else if (application.canApproveBuilding ||
                        application.canApproveApartment)
                      TextButton(
                        key: ValueKey('application-reject-${application.id}'),
                        onPressed: vm.busy ? null : () => _reject(application),
                        child: Text(context.l10n.joinReject),
                      ),
                    const SizedBox(height: Space.xl),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _pendingCard(JoinApplication a) => GlassPanel(
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          a.building.name,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700),
        ),
        if (!a.mine)
          Text(
            a.applicantName,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              color: context.glass.accent,
            ),
          ),
        Text(
          context.l10n.joinApartmentLabel(a.apartment),
          style: TextStyle(color: context.glass.muted),
        ),
        const SizedBox(height: Space.l),
        _approvalLine(context.l10n.joinBuildingAdmin, a.buildingApproved),
        if (a.apartmentHasAdmin) ...[
          const SizedBox(height: Space.s),
          _approvalLine(context.l10n.joinApartmentAdmin, a.apartmentApproved),
        ] else ...[
          const SizedBox(height: Space.s),
          Text(
            a.mine
                ? context.l10n.joinNewApartmentMine
                : context.l10n.joinNewApartmentOther,
            style: TextStyle(fontSize: 12, color: context.glass.muted),
          ),
        ],
      ],
    ),
  );

  Widget _approvalLine(String label, bool approved) => Row(
    children: [
      Icon(
        approved ? Icons.check_circle_outline : Icons.schedule_rounded,
        size: 18,
        color: approved ? context.glass.accent : context.glass.muted,
      ),
      const SizedBox(width: Space.s),
      Expanded(child: Text(label)),
      Text(
        approved ? context.l10n.joinApproved : context.l10n.joinWaiting,
        style: TextStyle(
          color: approved ? context.glass.accent : context.glass.muted,
          fontSize: 12,
        ),
      ),
    ],
  );

  Future<void> _approve(JoinApplication a, bool building) async {
    final succeeded = await _perform(
      () => vm.repository.approve(a.id, byBuildingAdmin: building),
    );
    if (!succeeded || !mounted) return;
    if (a.mine && vm.homes.any((h) => h.id == a.building.id)) {
      final approved = context.l10n.joinApprovedSwitch;
      await _perform(() => vm.select(a.building.id), refresh: false);
      _message(approved);
    }
  }

  Future<void> _reject(JoinApplication a) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(ctx.l10n.joinRejectTitle(a.applicantName)),
        content: Text(ctx.l10n.joinRejectBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(ctx.l10n.commonCancel),
          ),
          FilledButton(
            key: const Key('application-reject-confirm'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(ctx.l10n.joinReject),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    await _perform(() => vm.repository.reject(a.id));
  }

  Future<void> _openInquiries(BuildingUpdate note) async {
    if (vm.active?.id != note.buildingId) {
      await _perform(() => vm.select(note.buildingId), refresh: false);
    }
    if (!mounted || vm.active?.id != note.buildingId) return;
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => InquiriesScreen(
          repository: vm.repository.committee.inquiries,
          buildingId: note.buildingId,
        ),
      ),
    );
  }

  ({IconData icon, String title, String body}) _updateText(BuildingUpdate u) {
    final l10n = context.l10n;
    final when = u.startsAt == null ? '' : ' · ${parkingTime(u.startsAt!)}';
    final quote = u.text.isEmpty ? '' : '\n${l10n.joinUpdateQuote(u.text)}';
    return switch (u.type) {
      'community.application_rejected' => (
        icon: Icons.info_outline_rounded,
        title: l10n.joinUpdateRejectedTitle,
        body: l10n.joinUpdateRejectedBody(u.buildingName),
      ),
      'community.member_removed' => (
        icon: Icons.info_outline_rounded,
        title: l10n.joinUpdateRemovedTitle,
        body: l10n.joinUpdateRemovedBody(u.buildingName),
      ),
      'board.reply' => (
        icon: Icons.chat_bubble_outline_rounded,
        title: l10n.joinUpdateBoardReplyTitle,
        body: '${u.buildingName}$quote',
      ),
      'board.report' => (
        icon: Icons.flag_outlined,
        title: l10n.joinUpdateBoardReportTitle,
        body: '${u.buildingName}$quote\n${l10n.joinUpdateBoardReportHint}',
      ),
      'parking.booked' => (
        icon: Icons.local_parking_rounded,
        title: l10n.joinUpdateParkingBookedTitle,
        body: l10n.joinUpdateParkingBookedBody(u.text, when, u.buildingName),
      ),
      'parking.booking_cancelled' => (
        icon: Icons.local_parking_rounded,
        title: l10n.joinUpdateParkingBookingCancelledTitle,
        body: l10n.joinUpdateParkingBookingCancelledBody(u.text, when),
      ),
      'parking.offer_cancelled' => (
        icon: Icons.local_parking_rounded,
        title: l10n.joinUpdateParkingOfferCancelledTitle,
        body: l10n.joinUpdateParkingOfferCancelledBody(u.text, when),
      ),
      'committee.inquiry' => (
        icon: Icons.mark_email_unread_outlined,
        title: l10n.joinUpdateInquiryTitle,
        body: '${u.buildingName}$quote',
      ),
      'committee.inquiry_reply' => (
        icon: Icons.mark_email_unread_outlined,
        title: l10n.joinUpdateInquiryReplyTitle,
        body: '${u.buildingName}$quote',
      ),
      _ => (
        icon: Icons.notifications_none_rounded,
        title: l10n.joinUpdateGenericTitle,
        body: u.buildingName,
      ),
    };
  }
}

class _JoinForm extends StatefulWidget {
  const _JoinForm({
    required this.repository,
    required this.onApply,
    this.initialCode,
  });
  final String? initialCode;
  final BuildingRepository repository;
  final Future<void> Function(BuildingHome, String, String?, String) onApply;
  @override
  State<_JoinForm> createState() => _JoinFormState();
}

class _JoinFormState extends State<_JoinForm> with _AsyncForm<_JoinForm> {
  final form = GlobalKey<FormState>();
  final code = TextEditingController(),
      apartment = TextEditingController(),
      floor = TextEditingController(),
      household = TextEditingController();
  BuildingHome? found;
  ApartmentStatus? status;
  String? error, lookupError;
  Timer? debounce;
  int lookupVersion = 0;
  bool checkingApartment = false;

  void _resetApartment() {
    debounce?.cancel();
    lookupVersion++;
    status = null;
    lookupError = null;
    checkingApartment = false;
    household.clear();
  }

  void _queueApartmentCheck() {
    setState(_resetApartment);
    if (found == null || !RegExp(r'^[0-9]+$').hasMatch(apartment.text)) return;
    setState(() => checkingApartment = true);
    final version = lookupVersion;
    debounce = Timer(const Duration(milliseconds: 300), () async {
      try {
        final result = await widget.repository.apartmentStatus(
          found!,
          apartment.text,
        );
        if (!mounted || version != lookupVersion) return;
        setState(() {
          status = result;
          checkingApartment = false;
        });
      } catch (error) {
        if (!mounted || version != lookupVersion) return;
        setState(() {
          lookupError = buildingErrorMessage(error);
          checkingApartment = false;
        });
      }
    });
  }

  @override
  void initState() {
    super.initState();
    final invited = widget.initialCode;
    if (invited == null) return;
    code.text = invited;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _checkCode();
    });
  }

  void _checkCode() {
    if (submitting) return;
    if (code.text.trim().isEmpty) {
      setState(() => error = context.l10n.joinCodeRequired);
      return;
    }
    submit(() async {
      final result = await widget.repository.resolveCode(code.text);
      if (!mounted) return;
      setState(() {
        _resetApartment();
        found = result;
        error = found == null ? context.l10n.joinCodeNotFound : null;
      });
      _queueApartmentCheck();
    });
  }

  @override
  void dispose() {
    debounce?.cancel();
    code.dispose();
    apartment.dispose();
    floor.dispose();
    household.dispose();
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
          Eyebrow(context.l10n.joinFormEyebrow),
          const SizedBox(height: Space.s),
          Text(
            context.l10n.joinFormTitle,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: Space.s),
          Text(
            context.l10n.joinFormIntro,
            style: TextStyle(color: context.glass.muted),
          ),
          const SizedBox(height: Space.xxl),
          TextField(
            key: const Key('join-code'),
            controller: code,
            enabled: !submitting,
            textDirection: TextDirection.ltr,
            textCapitalization: TextCapitalization.characters,
            textInputAction: TextInputAction.search,
            onSubmitted: (_) => _checkCode(),
            decoration: InputDecoration(
              labelText: context.l10n.joinCodeLabel,
              errorText: error,
            ),
            onChanged: (_) => setState(() {
              found = null;
              error = null;
              _resetApartment();
            }),
          ),
          const SizedBox(height: Space.m),
          if (!widget.repository.isRemote)
            Text(
              context.l10n.joinDemoCodeHint,
              style: TextStyle(fontSize: 12, color: context.glass.muted),
            ),
          const SizedBox(height: Space.m),
          OutlinedButton(
            onPressed: submitting ? null : _checkCode,
            child: Text(context.l10n.joinCheckCode),
          ),
          if (submitError != null)
            Text(submitError!, style: TextStyle(color: context.glass.error)),
          if (found != null) ...[
            const SizedBox(height: Space.xl),
            GlassPanel(
              child: _FeatureLine(
                Icons.apartment_rounded,
                found!.name,
                found!.address,
              ),
            ),
            const SizedBox(height: Space.xl),
            _apartmentField(
              apartment,
              key: const Key('join-apartment'),
              onChanged: (_) => _queueApartmentCheck(),
            ),
            const SizedBox(height: Space.m),
            if (checkingApartment)
              Text(
                context.l10n.joinCheckingApartment,
                style: TextStyle(color: context.glass.muted),
              ),
            if (lookupError != null) ...[
              Text(lookupError!, style: TextStyle(color: context.glass.error)),
              TextButton(
                onPressed: _queueApartmentCheck,
                child: Text(context.l10n.joinCheckApartmentAgain),
              ),
            ],
            if (status != null) ...[
              GlassPanel(
                child: _FeatureLine(
                  status!.exists
                      ? Icons.verified_user_outlined
                      : Icons.home_outlined,
                  status!.exists
                      ? context.l10n.joinExistingHomeTitle
                      : context.l10n.joinNewHomeTitle,
                  status!.hasAdmin
                      ? context.l10n.joinNeedsBothApprovals
                      : status!.exists
                      ? context.l10n.joinExistingHomeNote
                      : context.l10n.joinNewHomeNote,
                ),
              ),
              if (!status!.exists) ...[
                const SizedBox(height: Space.l),
                _field(
                  household,
                  context.l10n.joinHouseholdLabel,
                  context.l10n.joinHouseholdHint,
                  required: false,
                  maxLength: 60,
                  key: const Key('join-household-name'),
                ),
              ],
            ],
            const SizedBox(height: Space.l),
            _field(
              floor,
              context.l10n.joinFloorLabel,
              '',
              required: false,
              maxLength: 20,
            ),
            const SizedBox(height: Space.xl),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                key: const Key('join-submit'),
                onPressed: submitting || status == null || checkingApartment
                    ? null
                    : () {
                        if (form.currentState!.validate()) {
                          submit(
                            () => widget.onApply(
                              found!,
                              normalizeApartment(apartment.text),
                              floor.text.trim(),
                              status!.exists ? '' : household.text.trim(),
                            ),
                          );
                        }
                      },
                child: Text(context.l10n.joinSubmit),
              ),
            ),
          ],
        ],
      ),
    ),
  );
}
