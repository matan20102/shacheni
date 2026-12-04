import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../data/building/committee_repository.dart';
import '../../l10n/l10n.dart';
import 'committee_inquiries.dart';
import 'glass_widgets.dart';

String _month(int month) {
  final t = tr;
  return [
    t.committeeMonth1,
    t.committeeMonth2,
    t.committeeMonth3,
    t.committeeMonth4,
    t.committeeMonth5,
    t.committeeMonth6,
    t.committeeMonth7,
    t.committeeMonth8,
    t.committeeMonth9,
    t.committeeMonth10,
    t.committeeMonth11,
    t.committeeMonth12,
  ][month - 1];
}

/// "יום ג׳ 15.12", or "שבת 19.12".
String committeeDate(DateTime d) {
  final t = tr;
  final weekday = [
    t.committeeWeekdayMon,
    t.committeeWeekdayTue,
    t.committeeWeekdayWed,
    t.committeeWeekdayThu,
    t.committeeWeekdayFri,
    t.committeeWeekdaySat,
    t.committeeWeekdaySun,
  ][d.weekday - 1];
  return t.committeeDate(weekday, d.day, d.month);
}

/// The name residents see for a charge: a monthly fee carries its month.
/// The server names every monthly charge with one fixed Hebrew title, so the
/// name of a monthly charge comes from the app's own text instead.
String committeeTitle(CommitteeCharge c) {
  final title = c.monthly ? tr.committeeMonthlyFeeTitle : c.title;
  return c.monthly && c.period != null
      ? tr.committeeTitleWithMonth(title, _month(c.period!.month))
      : title;
}

String shekels(int amount) => '\u2066$amount ₪\u2069';

/// Payment methods by their stored code, named for a list of choices.
Map<String, String> _methods() => {
  'bit': 'bit',
  'paybox': 'PayBox',
  'cash': tr.committeeMethodCash,
};

class CommitteeScreen extends StatefulWidget {
  const CommitteeScreen({
    super.key,
    required this.repository,
    required this.buildingId,
    required this.apartment,
    this.openLink,
  });
  final CommitteeRepository repository;
  final String buildingId, apartment;

  /// Opens a payment link; replaceable in tests.
  final Future<bool> Function(Uri uri)? openLink;
  @override
  State<CommitteeScreen> createState() => _CommitteeScreenState();
}

class _CommitteeScreenState extends State<CommitteeScreen> {
  late final model = CommitteeViewModel(widget.repository, widget.buildingId)
    ..load();

  @override
  void dispose() {
    model.dispose();
    super.dispose();
  }

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));

  Future<void> _open(String link) async {
    final uri = Uri.tryParse(link);
    var ok = false;
    // The server only stores https links; never hand anything else to the OS.
    if (uri != null && uri.scheme == 'https') {
      try {
        ok =
            await (widget.openLink ??
                (u) => launchUrl(u, mode: LaunchMode.externalApplication))(uri);
      } catch (_) {}
    }
    if (!ok && mounted) _message(context.l10n.committeeLinkFailed);
  }

  Future<void> _reportPaid(CommitteeCharge c) async {
    final settings = model.snapshot.settings;
    final method = await showDialog<String>(
      context: context,
      builder: (ctx) => SimpleDialog(
        title: Text(ctx.l10n.committeeHowPaidTitle),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 8),
            child: Text(
              ctx.l10n.committeeHowPaidBody(committeeTitle(c)),
              style: TextStyle(color: ctx.glass.muted),
            ),
          ),
          for (final m in _methods().entries)
            if (m.key == 'cash' ||
                (m.key == 'bit' && settings.bitLink.isNotEmpty) ||
                (m.key == 'paybox' && settings.payboxLink.isNotEmpty) ||
                !settings.canPayInApp)
              SimpleDialogOption(
                key: ValueKey('committee-method-${m.key}'),
                onPressed: () => Navigator.pop(ctx, m.key),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Text(m.value, style: const TextStyle(fontSize: 16)),
                ),
              ),
        ],
      ),
    );
    if (method == null || !mounted) return;
    final ok = await model.run(
      () => widget.repository.reportPaid(c.id, method),
    );
    if (mounted) {
      _message(
        ok
            ? context.l10n.committeeReportThanks
            : model.error ?? context.l10n.committeeNotSaved,
      );
    }
  }

  Future<void> _sheet(Widget Function(BuildContext) builder) =>
      showModalBottomSheet<void>(
        context: context,
        useSafeArea: true,
        isScrollControlled: true,
        constraints: const BoxConstraints(maxWidth: 640),
        builder: (ctx) => Padding(
          padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
          child: builder(ctx),
        ),
      );

  Future<void> _addCharge() => _sheet(
    (ctx) => ChargeEditor(
      onSave: (title, notes, amount, due) => model.run(
        () => widget.repository.addCharge(
          widget.buildingId,
          title: title,
          notes: notes,
          amount: amount,
          dueOn: due,
        ),
      ),
      error: () => model.error,
    ),
  );

  Future<void> _settings() => _sheet(
    (ctx) => CommitteeSettingsEditor(
      model: model,
      onSave: (s) =>
          model.run(() => widget.repository.saveSettings(widget.buildingId, s)),
      onMember: (m, on) =>
          model.run(() => widget.repository.setMember(m.id, on)),
    ),
  );

  Future<void> _payments(CommitteeCharge c) => _sheet(
    (ctx) => ChargePayments(
      model: model,
      chargeId: c.id,
      onMark: (a, paid) => model.run(
        () => widget.repository.markPaid(c.id, a.apartmentId, paid),
      ),
      onCancel: () async {
        final sure = await showDialog<bool>(
          context: ctx,
          builder: (d) => AlertDialog(
            title: Text(d.l10n.committeeCancelTitle(committeeTitle(c))),
            content: Text(d.l10n.committeeCancelBody),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(d, false),
                child: Text(d.l10n.commonBack),
              ),
              FilledButton(
                key: const Key('committee-cancel-confirm'),
                onPressed: () => Navigator.pop(d, true),
                child: Text(d.l10n.committeeCancelCharge),
              ),
            ],
          ),
        );
        if (sure != true) return;
        final ok = await model.run(() => widget.repository.cancelCharge(c.id));
        if (ok && ctx.mounted) Navigator.pop(ctx);
        if (mounted) {
          _message(
            ok
                ? context.l10n.committeeChargeCancelled
                : model.error ?? context.l10n.committeeNotCancelled,
          );
        }
      },
    ),
  );

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: model,
    builder: (context, _) {
      final s = model.snapshot;
      final open = s.charges.where((c) => !c.settled).toList()
        ..sort((a, b) => a.dueOn.compareTo(b.dueOn));
      final settled = s.charges.where((c) => c.settled).toList();
      return RefreshIndicator(
        onRefresh: model.load,
        child: ListView(
          key: const Key('committee-list'),
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 120),
          children: [
            Eyebrow(context.l10n.committeeEyebrow),
            const SizedBox(height: Space.xs),
            Text(
              context.l10n.committeeHeading,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: Space.s),
            Text(
              s.committee.isEmpty
                  ? context.l10n.committeeIntro
                  : context.l10n.committeeMembersLine(s.committee.join(', ')),
              style: TextStyle(color: context.glass.muted),
            ),
            if (s.isCommittee) ...[
              const SizedBox(height: Space.l),
              Row(
                children: [
                  Expanded(
                    child: FilledButton.icon(
                      key: const Key('committee-add'),
                      onPressed: model.saving ? null : _addCharge,
                      icon: const Icon(Icons.add_rounded),
                      label: Text(context.l10n.committeeNewCharge),
                    ),
                  ),
                  const SizedBox(width: Space.s),
                  Expanded(
                    child: OutlinedButton.icon(
                      key: const Key('committee-settings'),
                      onPressed: model.saving ? null : _settings,
                      icon: const Icon(Icons.tune_rounded),
                      label: Text(context.l10n.committeeFeeAndPayment),
                    ),
                  ),
                ],
              ),
            ],
            const SizedBox(height: Space.l),
            InquiriesEntry(
              repository: widget.repository.inquiries,
              buildingId: widget.buildingId,
            ),
            const SizedBox(height: Space.xl),
            if (model.loading || model.saving)
              const Padding(
                padding: EdgeInsets.only(bottom: 12),
                child: LinearProgressIndicator(minHeight: 2),
              ),
            if (model.error != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: StateMessage(
                  icon: Icons.error_outline_rounded,
                  title: model.error!,
                  error: true,
                  action: TextButton(
                    onPressed: model.loading || model.saving
                        ? null
                        : model.load,
                    child: Text(context.l10n.commonRetry),
                  ),
                ),
              ),
            if (!model.loaded && model.loading)
              LoadingState(label: context.l10n.committeeLoading)
            else if (model.error == null && s.charges.isEmpty)
              StateMessage(
                icon: Icons.account_balance_wallet_outlined,
                title: s.isCommittee
                    ? context.l10n.committeeEmptyTitleCommittee
                    : context.l10n.committeeEmptyTitleResident,
                text: s.isCommittee
                    ? context.l10n.committeeEmptyTextCommittee
                    : context.l10n.committeeEmptyTextResident,
              )
            else ...[
              if (open.isNotEmpty)
                SectionTitle(context.l10n.committeeSectionToPay),
              for (final c in open)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: _chargeCard(c),
                ),
              if (settled.isNotEmpty) ...[
                const SizedBox(height: Space.s),
                SectionTitle(context.l10n.committeeSectionPaid),
                for (final c in settled)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: _settledRow(c),
                  ),
              ],
            ],
          ],
        ),
      );
    },
  );

  Widget _chargeCard(CommitteeCharge c) {
    final t = context.glass;
    final s = model.snapshot.settings;
    final today = DateUtils.dateOnly(DateTime.now());
    final late = c.dueOn.isBefore(today) && c.myStatus.isEmpty;
    final reported = c.myStatus == 'reported';
    return GlassPanel(
      key: ValueKey('committee-charge-${c.id}'),
      padding: const EdgeInsets.all(Space.l),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      committeeTitle(c),
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: Space.xs),
                    Text(
                      context.l10n.committeeDueBy(committeeDate(c.dueOn)),
                      style: TextStyle(color: late ? t.error : t.muted),
                    ),
                  ],
                ),
              ),
              Text(
                shekels(c.amount),
                style: Theme.of(context).textTheme.headlineSmall
                    ?.copyWith(fontWeight: FontWeight.w800),
              ),
            ],
          ),
          if (c.notes.isNotEmpty) ...[
            const SizedBox(height: Space.s),
            Text(c.notes),
          ],
          const SizedBox(height: Space.m),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (reported)
                SoftTag(
                  context.l10n.committeeAwaitingConfirm,
                  icon: Icons.hourglass_top_rounded,
                )
              else if (late)
                SoftTag(
                  context.l10n.committeeOverdue,
                  color: t.error,
                  icon: Icons.schedule_rounded,
                ),
              if (c.households > 0)
                SoftTag(
                  context.l10n.committeePaidCount(c.paid, c.households),
                  color: t.muted,
                  icon: Icons.groups_2_outlined,
                ),
            ],
          ),
          const SizedBox(height: Space.m),
          if (!reported) ...[
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (s.bitLink.isNotEmpty)
                  FilledButton(
                    key: ValueKey('committee-bit-${c.id}'),
                    onPressed: () => _open(s.bitLink),
                    child: Text(context.l10n.committeePayWith('bit')),
                  ),
                if (s.payboxLink.isNotEmpty)
                  OutlinedButton(
                    key: ValueKey('committee-paybox-${c.id}'),
                    onPressed: () => _open(s.payboxLink),
                    child: Text(context.l10n.committeePayWith('PayBox')),
                  ),
                TextButton.icon(
                  key: ValueKey('committee-paid-${c.id}'),
                  onPressed: model.saving ? null : () => _reportPaid(c),
                  icon: const Icon(Icons.check_rounded),
                  label: Text(context.l10n.committeeIPaid),
                ),
              ],
            ),
            if (!s.canPayInApp || s.cashNote.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: Space.s),
                child: Text(
                  [
                    if (!s.canPayInApp) context.l10n.committeeCashAllowed,
                    if (s.cashNote.isNotEmpty)
                      context.l10n.committeeCashNote(s.cashNote),
                  ].join(' '),
                  style: TextStyle(color: t.muted, fontSize: 13),
                ),
              ),
          ],
          if (model.snapshot.isCommittee)
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                key: ValueKey('committee-payments-${c.id}'),
                onPressed: model.saving ? null : () => _payments(c),
                icon: const Icon(Icons.fact_check_outlined),
                label: Text(
                  _waiting(c) > 0
                      ? context.l10n.committeeWhoPaidWaiting(_waiting(c))
                      : context.l10n.committeeWhoPaid,
                ),
              ),
            ),
        ],
      ),
    );
  }

  int _waiting(CommitteeCharge c) =>
      c.apartments.where((a) => a.status == 'reported').length;

  Widget _settledRow(CommitteeCharge c) => GlassPanel(
    key: ValueKey('committee-settled-${c.id}'),
    faded: true,
    padding: const EdgeInsets.symmetric(horizontal: Space.l, vertical: 12),
    child: Row(
      children: [
        Icon(Icons.check_circle_rounded, color: context.glass.accent),
        const SizedBox(width: Space.s),
        Expanded(child: Text(committeeTitle(c))),
        Text(shekels(c.amount)),
        if (model.snapshot.isCommittee)
          IconButton(
            tooltip: context.l10n.committeeWhoPaid,
            onPressed: model.saving ? null : () => _payments(c),
            icon: const Icon(Icons.fact_check_outlined),
          ),
      ],
    ),
  );
}

/// The committee's form for a one-off charge, such as a repair.
class ChargeEditor extends StatefulWidget {
  const ChargeEditor({super.key, required this.onSave, required this.error});
  final Future<bool> Function(
    String title,
    String notes,
    int amount,
    DateTime due,
  )
  onSave;
  final String? Function() error;
  @override
  State<ChargeEditor> createState() => _ChargeEditorState();
}

class _ChargeEditorState extends State<ChargeEditor> {
  final form = GlobalKey<FormState>();
  final title = TextEditingController(),
      amount = TextEditingController(),
      notes = TextEditingController();
  DateTime due = DateUtils.dateOnly(DateTime.now())
      .add(const Duration(days: 14));
  bool saving = false;
  String? error;

  @override
  void dispose() {
    title.dispose();
    amount.dispose();
    notes.dispose();
    super.dispose();
  }

  Future<void> _pickDue() async {
    final today = DateUtils.dateOnly(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: due,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );
    if (picked != null && mounted) setState(() => due = picked);
  }

  Future<void> _save() async {
    if (saving || !form.currentState!.validate()) return;
    setState(() {
      saving = true;
      error = null;
    });
    final ok = await widget.onSave(
      title.text.trim(),
      notes.text.trim(),
      int.parse(amount.text.trim()),
      due,
    );
    if (!mounted) return;
    if (ok) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.committeeChargePublished)),
      );
    } else {
      setState(() {
        saving = false;
        error = widget.error();
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !saving,
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
      child: Form(
        key: form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.l10n.committeeNewCharge,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: Space.s),
            Text(
              context.l10n.committeeChargeIntro,
              style: TextStyle(color: context.glass.muted),
            ),
            const SizedBox(height: Space.xxl),
            TextFormField(
              key: const Key('charge-title'),
              controller: title,
              enabled: !saving,
              maxLength: 80,
              decoration: InputDecoration(
                labelText: context.l10n.committeeChargeTitleLabel,
                hintText: context.l10n.committeeChargeTitleHint,
              ),
              validator: (v) => (v?.trim().isEmpty ?? true)
                  ? context.l10n.committeeChargeTitleRequired
                  : null,
            ),
            const SizedBox(height: Space.m),
            TextFormField(
              key: const Key('charge-amount'),
              controller: amount,
              enabled: !saving,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                labelText: context.l10n.committeeChargeAmountLabel,
                suffixText: '₪',
              ),
              validator: (v) {
                final n = int.tryParse(v?.trim() ?? '');
                return n == null || n < 1 || n > 100000
                    ? context.l10n.committeeChargeAmountInvalid
                    : null;
              },
            ),
            const SizedBox(height: Space.m),
            OutlinedButton.icon(
              key: const Key('charge-due'),
              onPressed: saving ? null : _pickDue,
              icon: const Icon(Icons.event_outlined),
              label: Text(context.l10n.committeeDueBy(committeeDate(due))),
            ),
            const SizedBox(height: Space.m),
            TextFormField(
              key: const Key('charge-notes'),
              controller: notes,
              enabled: !saving,
              maxLength: 500,
              maxLines: 3,
              decoration: InputDecoration(
                labelText: context.l10n.committeeChargeNotesLabel,
                hintText: context.l10n.committeeChargeNotesHint,
              ),
            ),
            if (int.tryParse(amount.text.trim()) case final n? when n > 0) ...[
              const SizedBox(height: Space.s),
              GlassPanel(
                tone: GlassTone.accent,
                padding: const EdgeInsets.all(Space.l),
                child: Text(
                  context.l10n.committeeChargeSummary(
                    shekels(n),
                    committeeDate(due),
                  ),
                ),
              ),
            ],
            if (error != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  error!,
                  style: TextStyle(color: context.glass.error),
                ),
              ),
            const SizedBox(height: Space.xxl),
            FilledButton(
              key: const Key('charge-save'),
              onPressed: saving ? null : _save,
              child: Text(
                saving
                    ? context.l10n.commonSaving
                    : context.l10n.committeeChargePublish,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// Monthly fee, payment links and committee members.
class CommitteeSettingsEditor extends StatefulWidget {
  const CommitteeSettingsEditor({
    super.key,
    required this.model,
    required this.onSave,
    required this.onMember,
  });
  final CommitteeViewModel model;
  final Future<bool> Function(CommitteeSettings settings) onSave;
  final Future<bool> Function(CommitteeMember member, bool on) onMember;
  @override
  State<CommitteeSettingsEditor> createState() =>
      _CommitteeSettingsEditorState();
}

class _CommitteeSettingsEditorState extends State<CommitteeSettingsEditor> {
  final form = GlobalKey<FormState>();
  late final s = widget.model.snapshot.settings;
  late final amount = TextEditingController(
        text: s.monthlyAmount == 0 ? '' : '${s.monthlyAmount}',
      ),
      bit = TextEditingController(text: s.bitLink),
      paybox = TextEditingController(text: s.payboxLink),
      cash = TextEditingController(text: s.cashNote);
  late int day = s.monthlyDueDay;
  bool saving = false;
  String? error;

  @override
  void dispose() {
    amount.dispose();
    bit.dispose();
    paybox.dispose();
    cash.dispose();
    super.dispose();
  }

  String? _link(String? v, String name) {
    final text = v?.trim() ?? '';
    if (text.isEmpty) return null;
    return text.startsWith('https://') && !text.contains(' ')
        ? null
        : context.l10n.committeeLinkInvalid(name);
  }

  Future<void> _save() async {
    if (saving || !form.currentState!.validate()) return;
    setState(() {
      saving = true;
      error = null;
    });
    final ok = await widget.onSave(
      CommitteeSettings(
        monthlyAmount: int.tryParse(amount.text.trim()) ?? 0,
        monthlyDueDay: day,
        bitLink: bit.text.trim(),
        payboxLink: paybox.text.trim(),
        cashNote: cash.text.trim(),
      ),
    );
    if (!mounted) return;
    if (ok) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.committeeSettingsSaved)),
      );
    } else {
      setState(() {
        saving = false;
        error = widget.model.error;
      });
    }
  }

  @override
  Widget build(BuildContext context) => PopScope(
    canPop: !saving,
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
      child: Form(
        key: form,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              context.l10n.committeeFeeAndPayment,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: Space.xxl),
            Text(
              context.l10n.committeeMonthlyFee,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: Space.s),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextFormField(
                    key: const Key('committee-monthly'),
                    controller: amount,
                    enabled: !saving,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    decoration: InputDecoration(
                      labelText: context.l10n.committeeMonthlyAmountLabel,
                      hintText: context.l10n.committeeMonthlyAmountHint,
                      suffixText: '₪',
                    ),
                    validator: (v) =>
                        (int.tryParse(v?.trim() ?? '') ?? 0) > 100000
                        ? context.l10n.committeeAmountTooHigh
                        : null,
                  ),
                ),
                const SizedBox(width: Space.s),
                Expanded(
                  child: DropdownButtonFormField<int>(
                    key: const Key('committee-due-day'),
                    initialValue: day,
                    decoration: InputDecoration(
                      labelText: context.l10n.committeeDueDayLabel,
                    ),
                    items: [
                      for (var d = 1; d <= 28; d++)
                        DropdownMenuItem(value: d, child: Text('$d')),
                    ],
                    onChanged: saving
                        ? null
                        : (v) => setState(() => day = v ?? day),
                  ),
                ),
              ],
            ),
            Text(
              context.l10n.committeeMonthlyExplain,
              style: TextStyle(color: context.glass.muted, fontSize: 13),
            ),
            const SizedBox(height: Space.xl),
            Text(
              context.l10n.committeeHowToPay,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: Space.s),
            TextFormField(
              key: const Key('committee-bit'),
              controller: bit,
              enabled: !saving,
              keyboardType: TextInputType.url,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                labelText: context.l10n.committeeBitLinkLabel,
              ),
              validator: (v) => _link(v, 'bit'),
            ),
            const SizedBox(height: Space.m),
            TextFormField(
              key: const Key('committee-paybox'),
              controller: paybox,
              enabled: !saving,
              keyboardType: TextInputType.url,
              textDirection: TextDirection.ltr,
              decoration: InputDecoration(
                labelText: context.l10n.committeePayboxLinkLabel,
              ),
              validator: (v) => _link(v, 'PayBox'),
            ),
            const SizedBox(height: Space.m),
            TextFormField(
              key: const Key('committee-cash'),
              controller: cash,
              enabled: !saving,
              maxLength: 200,
              decoration: InputDecoration(
                labelText: context.l10n.committeeCashLabel,
                hintText: context.l10n.committeeCashHint,
              ),
            ),
            if (error != null)
              Padding(
                padding: const EdgeInsets.only(top: 16),
                child: Text(
                  error!,
                  style: TextStyle(color: context.glass.error),
                ),
              ),
            const SizedBox(height: Space.l),
            FilledButton(
              key: const Key('committee-settings-save'),
              onPressed: saving ? null : _save,
              child: Text(
                saving ? context.l10n.commonSaving : context.l10n.committeeSave,
              ),
            ),
            const SizedBox(height: Space.xxl),
            Text(
              context.l10n.committeeMembersTitle,
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: Space.xs),
            Text(
              context.l10n.committeeMembersExplain,
              style: TextStyle(color: context.glass.muted, fontSize: 13),
            ),
            ListenableBuilder(
              listenable: widget.model,
              builder: (context, _) => Column(
                children: [
                  for (final m in widget.model.snapshot.members)
                    CheckboxListTile(
                      key: ValueKey('committee-member-${m.id}'),
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(m.name),
                      subtitle: Text(
                        m.isAdmin
                            ? context.l10n.committeeApartmentAdmin(m.apartment)
                            : context.l10n.committeeApartment(m.apartment),
                      ),
                      value: m.onCommittee,
                      onChanged: m.isAdmin || widget.model.saving
                          ? null
                          : (on) => widget.onMember(m, on ?? false),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

/// The committee's view of who paid one charge.
class ChargePayments extends StatelessWidget {
  const ChargePayments({
    super.key,
    required this.model,
    required this.chargeId,
    required this.onMark,
    required this.onCancel,
  });
  final CommitteeViewModel model;
  final String chargeId;
  final Future<bool> Function(CommitteeApartment apartment, bool paid) onMark;
  final Future<void> Function() onCancel;

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: model,
    builder: (context, _) {
      final c = model.snapshot.charges
          .where((c) => c.id == chargeId)
          .firstOrNull;
      if (c == null) return const SizedBox(height: 120);
      final t = context.glass;
      final waiting = c.apartments.where((a) => a.status == 'reported');
      final rest = c.apartments.where((a) => a.status != 'reported');
      Widget row(CommitteeApartment a) => CheckboxListTile(
        key: ValueKey('committee-apartment-${a.apartmentId}'),
        contentPadding: EdgeInsets.zero,
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(context.l10n.committeeApartment(a.apartment)),
        subtitle: Text(
          switch (a.status) {
            'confirmed' => switch (_methodName(a.method)) {
              null => context.l10n.committeeStatusPaid,
              final m => context.l10n.committeeStatusPaidWith(m),
            },
            'reported' => switch (_methodName(a.method)) {
              null => context.l10n.committeeStatusReported,
              final m => context.l10n.committeeStatusReportedWith(m),
            },
            _ => context.l10n.committeeStatusUnpaid,
          },
          style: TextStyle(color: a.status == 'reported' ? t.accent : t.muted),
        ),
        value: a.status == 'confirmed',
        onChanged: model.saving ? null : (v) => onMark(a, v ?? false),
      );
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              committeeTitle(c),
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: Space.s),
            Text(
              context.l10n.committeePaymentsSummary(
                shekels(c.amount),
                c.paid,
                c.households,
              ),
              style: TextStyle(color: t.muted),
            ),
            const SizedBox(height: Space.s),
            Text(
              context.l10n.committeePaymentsPrivacy,
              style: TextStyle(color: t.muted, fontSize: 13),
            ),
            if (model.saving) const LinearProgressIndicator(minHeight: 2),
            if (waiting.isNotEmpty) ...[
              const SizedBox(height: Space.l),
              SectionTitle(context.l10n.committeeSectionWaiting),
              for (final a in waiting) row(a),
            ],
            const SizedBox(height: Space.l),
            SectionTitle(context.l10n.committeeSectionAll),
            for (final a in rest) row(a),
            const SizedBox(height: Space.xl),
            TextButton.icon(
              key: const Key('committee-cancel'),
              onPressed: model.saving ? null : onCancel,
              icon: Icon(Icons.delete_outline_rounded, color: t.error),
              label: Text(
                context.l10n.committeeCancelCharge,
                style: TextStyle(color: t.error),
              ),
            ),
          ],
        ),
      );
    },
  );

  /// The method as it reads inside a sentence, or null when none is known.
  static String? _methodName(String m) => switch (m) {
    'bit' => 'bit',
    'paybox' => 'PayBox',
    'cash' => tr.committeeMethodCashInline,
    _ => null,
  };
}
