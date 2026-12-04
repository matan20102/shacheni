import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/widget_previews.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../../data/building/parking_repository.dart';
import '../../l10n/l10n.dart';
import 'glass_widgets.dart';

String parkingTime(DateTime date) =>
    '\u2066${tr.parkingDayMonth(date.day, date.month)} ·  ${date.hour.toString().padLeft(2, '0')}:${date.minute.toString().padLeft(2, '0')}\u2069';

Map<int, String> get parkingDayLetters => {
  DateTime.sunday: tr.parkingDayLetterSunday,
  DateTime.monday: tr.parkingDayLetterMonday,
  DateTime.tuesday: tr.parkingDayLetterTuesday,
  DateTime.wednesday: tr.parkingDayLetterWednesday,
  DateTime.thursday: tr.parkingDayLetterThursday,
  DateTime.friday: tr.parkingDayLetterFriday,
  DateTime.saturday: tr.parkingDayLetterSaturday,
};
Map<int, String> get parkingDayNames => {
  DateTime.sunday: tr.parkingDayNameSunday,
  DateTime.monday: tr.parkingDayNameMonday,
  DateTime.tuesday: tr.parkingDayNameTuesday,
  DateTime.wednesday: tr.parkingDayNameWednesday,
  DateTime.thursday: tr.parkingDayNameThursday,
  DateTime.friday: tr.parkingDayNameFriday,
  DateTime.saturday: tr.parkingDayNameSaturday,
};

/// Sunday first, as on an Israeli calendar.
const parkingWeekOrder = [
  DateTime.sunday,
  DateTime.monday,
  DateTime.tuesday,
  DateTime.wednesday,
  DateTime.thursday,
  DateTime.friday,
  DateTime.saturday,
];

/// The windows of a regular schedule: on each chosen weekday, [from]–[to],
/// starting today, for [weeks] weeks. An end at or before the start means the
/// window runs past midnight. Windows already over are skipped, and one that
/// has already begun starts now.
List<ParkingWindow> regularParkingWindows({
  required Set<int> days,
  required TimeOfDay from,
  required TimeOfDay to,
  required int weeks,
  required DateTime now,
}) {
  final overnight = to.hour * 60 + to.minute <= from.hour * 60 + from.minute;
  return [
        for (var d = 0; d < weeks * 7; d++)
          if (days.contains(DateTime(now.year, now.month, now.day + d).weekday))
            (
              start: DateTime(
                now.year,
                now.month,
                now.day + d,
                from.hour,
                from.minute,
              ),
              end: DateTime(
                now.year,
                now.month,
                now.day + d + (overnight ? 1 : 0),
                to.hour,
                to.minute,
              ),
            ),
      ]
      .where((w) => w.end.isAfter(now))
      .map(
        (w) => w.start.isBefore(now)
            ? (
                start: DateTime(
                  now.year,
                  now.month,
                  now.day,
                  now.hour,
                  now.minute,
                ),
                end: w.end,
              )
            : w,
      )
      .toList();
}

String _clock(TimeOfDay t) =>
    '\u2066${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}\u2069';

String _dayAndTime(DateTime t) => tr.parkingDayAndTime(
  parkingDayNames[t.weekday]!,
  tr.parkingDayMonth(t.day, t.month),
  _clock(TimeOfDay.fromDateTime(t)),
);

/// "א׳–ה׳", "כל יום", or the letters of the chosen days.
String parkingDaysLabel(Set<int> days) {
  if (days.length == 7) return tr.parkingEveryDay;
  const workweek = {1, 2, 3, 4, 7};
  if (days.length == 5 && days.containsAll(workweek)) {
    return tr.parkingWorkweek;
  }
  return [
    for (final d in parkingWeekOrder)
      if (days.contains(d)) parkingDayLetters[d]!,
  ].join(' ');
}

class ParkingScreen extends StatefulWidget {
  const ParkingScreen({
    super.key,
    required this.repository,
    required this.buildingId,
    required this.apartment,
  });
  final ParkingRepository repository;
  final String buildingId, apartment;
  @override
  State<ParkingScreen> createState() => _ParkingScreenState();
}

class _ParkingScreenState extends State<ParkingScreen>
    with WidgetsBindingObserver {
  late final model = ParkingViewModel(widget.repository, widget.buildingId)
    ..load();
  Timer? timer;
  int section = 0;
  AppLocalizations get l10n => context.l10n;
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _startTimer();
  }

  void _startTimer() {
    timer?.cancel();
    timer = Timer.periodic(const Duration(seconds: 15), (_) => _refresh());
  }

  void _refresh() {
    if (!model.loading && !model.saving) unawaited(model.load());
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    timer?.cancel();
    if (state == AppLifecycleState.resumed) {
      _refresh();
      _startTimer();
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    WidgetsBinding.instance.removeObserver(this);
    model.dispose();
    super.dispose();
  }

  void _message(String text) =>
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  Future<void> _remove(ParkingSpace space) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l10n.parkingRemoveTitle(space.label)),
        content: Text(l10n.parkingRemoveBody),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.commonBack),
          ),
          FilledButton(
            key: const Key('parking-remove-confirm'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(l10n.parkingRemoveConfirm),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final ok = await model.run(() => model.repository.removeSpace(space.id));
    if (!mounted) return;
    _message(
      ok ? l10n.parkingRemoved : model.error ?? l10n.parkingActionFailed,
    );
  }

  Future<void> _editor([ParkingSpace? space, bool details = false]) async {
    final saved = await showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      constraints: const BoxConstraints(maxWidth: 640),
      builder: (ctx) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(ctx).bottom),
        child: ParkingEditor(
          model: model,
          apartment: widget.apartment,
          space: space,
          details: details,
        ),
      ),
    );
    if (saved == true && mounted) {
      setState(() => section = 1);
      _message(details ? l10n.parkingDetailsUpdated : l10n.parkingPublished);
    }
  }

  Future<void> _act(ParkingOffer offer, {required bool cancel}) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(
          cancel
              ? (offer.ownSpace
                    ? l10n.parkingCancelShareTitle
                    : l10n.parkingCancelBookingTitle)
              : l10n.parkingBookTitle(offer.space.label),
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.parkingRangeTwoLines(
                parkingTime(offer.startsAt),
                parkingTime(offer.endsAt),
              ),
            ),
            const SizedBox(height: Space.m),
            Text(
              cancel
                  ? (offer.ownSpace
                        ? l10n.parkingCancelShareBody
                        : l10n.parkingCancelBookingBody)
                  : l10n.parkingBookBody,
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: Text(l10n.commonBack),
          ),
          FilledButton(
            key: const Key('parking-confirm'),
            onPressed: () => Navigator.pop(ctx, true),
            child: Text(
              cancel ? l10n.parkingCancelConfirm : l10n.parkingBookConfirm,
            ),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    final ok = await model.run(
      () => cancel
          ? widget.repository.cancel(offer.id)
          : widget.repository.book(offer.id),
    );
    if (!mounted) return;
    if (ok) {
      if (!cancel) setState(() => section = 2);
      _message(cancel ? l10n.parkingCancelSaved : l10n.parkingBooked);
    } else {
      _message(model.error ?? l10n.parkingActionIncomplete);
    }
  }

  @override
  Widget build(BuildContext context) => ListenableBuilder(
    listenable: model,
    builder: (context, _) {
      final now = DateTime.now();
      final offers = model.snapshot.offers
          .where((o) => o.endsAt.isAfter(now))
          .where(
            (o) => switch (section) {
              0 => o.canBook,
              1 => o.ownSpace,
              2 => o.myBooking,
              _ => false,
            },
          )
          .toList();
      return RefreshIndicator(
        onRefresh: model.load,
        child: ListView(
          key: const Key('parking-list'),
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 28),
          children: [
            Eyebrow(l10n.parkingEyebrow),
            const SizedBox(height: Space.xs),
            Text(
              l10n.parkingTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: Space.s),
            Text(
              l10n.parkingIntro,
              style: TextStyle(color: context.glass.muted),
            ),
            const SizedBox(height: Space.m),
            FilledButton.icon(
              key: const Key('parking-share'),
              onPressed: model.saving || model.loading ? null : () => _editor(),
              icon: const Icon(Icons.local_parking_rounded),
              label: Text(l10n.parkingShareMine),
            ),
            const SizedBox(height: Space.m),
            Wrap(
              spacing: 8,
              runSpacing: 4,
              children: [
                for (var i = 0; i < 4; i++)
                  ChoiceChip(
                    key: ValueKey('parking-section-$i'),
                    selected: section == i,
                    onSelected: (_) {
                      setState(() => section = i);
                      if (i == 3) unawaited(model.loadHistory());
                    },
                    label: Text(
                      [
                        l10n.parkingSectionAvailable,
                        l10n.parkingSectionOurs,
                        l10n.parkingSectionMyBookings,
                        l10n.parkingSectionHistory,
                      ][i],
                    ),
                  ),
              ],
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
                child: GlassPanel(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(model.error!),
                      TextButton(
                        onPressed: model.loading || model.saving
                            ? null
                            : model.load,
                        child: Text(l10n.commonRetry),
                      ),
                    ],
                  ),
                ),
              ),
            if (section == 1) ...[
              for (final space in model.snapshot.spaces)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GlassPanel(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _spaceTitle(
                          space,
                          l10n.parkingOfApartment(widget.apartment),
                        ),
                        const SizedBox(height: Space.m),
                        OutlinedButton.icon(
                          key: ValueKey('parking-share-${space.id}'),
                          onPressed: model.saving ? null : () => _editor(space),
                          icon: const Icon(Icons.add_rounded),
                          label: Text(l10n.parkingShareFreeTime),
                        ),
                        Wrap(
                          spacing: 4,
                          children: [
                            TextButton(
                              key: ValueKey('parking-edit-${space.id}'),
                              onPressed: model.saving
                                  ? null
                                  : () => _editor(space, true),
                              child: Text(l10n.parkingEditDetails),
                            ),
                            TextButton(
                              key: ValueKey('parking-remove-${space.id}'),
                              onPressed: model.saving
                                  ? null
                                  : () => _remove(space),
                              child: Text(l10n.parkingRemove),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              if (offers.isNotEmpty) SectionTitle(l10n.parkingSharedTimesTitle),
            ],
            if (section == 3)
              for (final past in model.history)
                Padding(
                  key: ValueKey('parking-history-${past.id}'),
                  padding: const EdgeInsets.only(bottom: 12),
                  child: GlassPanel(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _spaceTitle(
                          past.space,
                          past.ownSpace
                              ? l10n.parkingOurSpace
                              : l10n.parkingOfApartment(past.apartment),
                        ),
                        const SizedBox(height: Space.s),
                        Text(
                          l10n.parkingRangeOneLine(
                            parkingTime(past.startsAt),
                            parkingTime(past.endsAt),
                          ),
                        ),
                        const SizedBox(height: Space.xs),
                        Text(
                          _historyStatus(past),
                          style: TextStyle(
                            color: context.glass.muted,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            for (final offer in offers)
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: _offerCard(offer),
              ),
            if (!model.loading &&
                model.error == null &&
                offers.isEmpty &&
                (section != 3 || model.history.isEmpty) &&
                (section != 1 || model.snapshot.spaces.isEmpty))
              GlassPanel(
                padding: const EdgeInsets.all(22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.local_parking_rounded,
                      color: context.glass.accent,
                      size: 34,
                    ),
                    const SizedBox(height: Space.m),
                    Text(
                      [
                        l10n.parkingEmptyAvailableTitle,
                        l10n.parkingEmptyOursTitle,
                        l10n.parkingEmptyBookingsTitle,
                        l10n.parkingEmptyHistoryTitle,
                      ][section],
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: Space.s),
                    Text(
                      [
                        l10n.parkingEmptyAvailableBody,
                        l10n.parkingEmptyOursBody,
                        l10n.parkingEmptyBookingsBody,
                        l10n.parkingEmptyHistoryBody,
                      ][section],
                      style: TextStyle(color: context.glass.muted),
                    ),
                  ],
                ),
              ),
          ],
        ),
      );
    },
  );
  String _historyStatus(ParkingOffer o) {
    final who = o.bookerName;
    if (o.bookingStatus == 'confirmed') {
      return who.isEmpty
          ? l10n.parkingStatusBooked
          : l10n.parkingStatusBookedBy(who);
    }
    if (o.bookingStatus == 'cancelled') {
      return who.isEmpty
          ? l10n.parkingStatusBookingCancelled
          : l10n.parkingStatusBookingCancelledBy(who);
    }
    return o.status == 'cancelled'
        ? l10n.parkingStatusShareCancelled
        : l10n.parkingStatusNotBooked;
  }

  Widget _spaceTitle(ParkingSpace space, String subtitle) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: context.glass.chip,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Icon(Icons.local_parking_rounded, color: context.glass.accent),
      ),
      const SizedBox(width: Space.m),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              l10n.parkingSpaceName(space.label),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            Text(
              space.level.isEmpty
                  ? subtitle
                  : l10n.parkingSubtitleWithLevel(
                      subtitle,
                      '\u2066${space.level}\u2069',
                    ),
              style: TextStyle(fontSize: 12, color: context.glass.muted),
            ),
          ],
        ),
      ),
    ],
  );
  Widget _offerCard(ParkingOffer o) => GlassPanel(
    key: ValueKey('parking-offer-${o.id}'),
    padding: const EdgeInsets.all(16),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _spaceTitle(o.space, l10n.parkingApartment(o.apartment)),
        const SizedBox(height: Space.l),
        Text(
          l10n.parkingRangeTwoLines(
            parkingTime(o.startsAt),
            parkingTime(o.endsAt),
          ),
          style: const TextStyle(fontWeight: FontWeight.w600, height: 1.7),
        ),
        if (o.space.notes.isNotEmpty)
          Padding(
            padding: const EdgeInsets.only(top: 8),
            child: Text(
              o.space.notes,
              style: TextStyle(color: context.glass.muted),
            ),
          ),
        const SizedBox(height: Space.m),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            SoftTag(
              o.status == 'cancelled'
                  ? l10n.parkingStatusShareCancelled
                  : o.status == 'booked'
                  ? (o.myBooking
                        ? l10n.parkingStatusBookedForYou
                        : o.bookerName.isEmpty
                        ? l10n.parkingStatusBooked
                        : l10n.parkingStatusBookedBy(o.bookerName))
                  : o.myBooking && o.bookingStatus == 'cancelled'
                  ? l10n.parkingStatusCancelledAvailable
                  : l10n.parkingStatusFreeShare,
              icon: o.status == 'booked'
                  ? Icons.check_circle_outline_rounded
                  : Icons.favorite_border_rounded,
            ),
          ],
        ),
        if (o.canBook || o.canCancel)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                if (o.canBook)
                  FilledButton(
                    key: ValueKey('parking-book-${o.id}'),
                    onPressed: model.saving
                        ? null
                        : () => _act(o, cancel: false),
                    child: Text(l10n.parkingBookWholeRange),
                  ),
                if (o.canCancel)
                  TextButton(
                    key: ValueKey('parking-cancel-${o.id}'),
                    onPressed: model.saving
                        ? null
                        : () => _act(o, cancel: true),
                    child: Text(
                      o.ownSpace
                          ? l10n.parkingCancelShare
                          : l10n.parkingCancelBooking,
                    ),
                  ),
              ],
            ),
          ),
      ],
    ),
  );
}

class ParkingEditor extends StatefulWidget {
  const ParkingEditor({
    super.key,
    required this.model,
    required this.apartment,
    this.space,
    this.details = false,
  });
  final ParkingViewModel model;
  final String apartment;
  final ParkingSpace? space;

  /// Edits the space itself instead of publishing a window for it.
  /// Otherwise the editor shares a space, adding it first when it is new.
  final bool details;
  @override
  State<ParkingEditor> createState() => _ParkingEditorState();
}

class _ParkingEditorState extends State<ParkingEditor> {
  final form = GlobalKey<FormState>();
  AppLocalizations get l10n => context.l10n;

  /// The household's spaces, to pick which one is being shared.
  late final List<ParkingSpace> spaces = widget.model.snapshot.spaces;

  /// The space being shared; null means a new one, typed in below.
  late ParkingSpace? chosen =
      widget.space ?? (spaces.isEmpty ? null : spaces.first);

  /// Set once a new space was saved, so a retry after a failed publish
  /// shares it instead of adding it twice.
  String? createdId;

  late final label = TextEditingController(text: widget.space?.label ?? ''),
      level = TextEditingController(text: chosen?.level ?? ''),
      notes = TextEditingController(text: chosen?.notes ?? '');
  bool get describing => widget.details;

  void _choose(ParkingSpace? space) => setState(() {
    chosen = space;
    level.text = space?.level ?? '';
    notes.text = space?.notes ?? '';
    error = null;
  });

  /// false: one continuous stretch (start to end, may span days).
  /// true: the same hours on chosen weekdays, for a number of weeks.
  bool regular = false;
  Set<int> days = {1, 2, 3, 4, 7};
  TimeOfDay dailyFrom = const TimeOfDay(hour: 7, minute: 0);
  TimeOfDay dailyTo = const TimeOfDay(hour: 14, minute: 0);
  int weeks = 4;

  /// Week counts on offer; 4 weeks of every day is 28 windows, under the
  /// server's limit of 31 per publish.
  Map<int, String> get weekChoices => {
    1: l10n.parkingWeeksOne,
    2: l10n.parkingWeeksTwo,
    4: l10n.parkingWeeksFour,
  };

  List<ParkingWindow> _windows() => regularParkingWindows(
    days: days,
    from: dailyFrom,
    to: dailyTo,
    weeks: weeks,
    now: DateTime.now(),
  );

  late DateTime start = _initialStart();
  DateTime _initialStart() {
    final now = DateTime.now();
    return DateTime(
      now.year,
      now.month,
      now.day,
      now.hour,
      now.minute,
    ).add(const Duration(minutes: 15));
  }

  late DateTime end = start.add(const Duration(hours: 2));
  bool saving = false;
  String? error;
  @override
  void dispose() {
    label.dispose();
    level.dispose();
    notes.dispose();
    super.dispose();
  }

  Future<void> _pick(bool from) async {
    final value = from ? start : end;
    final today = DateUtils.dateOnly(DateTime.now());
    final date = await showDatePicker(
      context: context,
      initialDate: value.isBefore(today) ? today : value,
      firstDate: today,
      lastDate: today.add(const Duration(days: 180)),
    );
    if (date == null || !mounted) return;
    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.fromDateTime(value),
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (time == null || !mounted) return;
    setState(() {
      final picked = DateTime(
        date.year,
        date.month,
        date.day,
        time.hour,
        time.minute,
      );
      if (from) {
        // Moving the start past the end keeps the chosen length instead of
        // leaving an invalid range for the user to discover on save.
        if (!end.isAfter(picked)) {
          end = picked.add(
            end.isAfter(start)
                ? end.difference(start)
                : const Duration(hours: 2),
          );
        }
        start = picked;
      } else {
        end = picked;
      }
    });
  }

  Future<void> _pickDaily(bool from) async {
    final time = await showTimePicker(
      context: context,
      initialTime: from ? dailyFrom : dailyTo,
      builder: (context, child) => MediaQuery(
        data: MediaQuery.of(context).copyWith(alwaysUse24HourFormat: true),
        child: child!,
      ),
    );
    if (time == null || !mounted) return;
    setState(() => from ? dailyFrom = time : dailyTo = time);
  }

  String get _summary {
    if (!regular) {
      return l10n.parkingSummaryContinuous(
        _dayAndTime(start),
        _dayAndTime(end),
      );
    }
    return l10n.parkingSummaryRegular(
      days.length == 7
          ? l10n.parkingSummaryEveryDay
          : l10n.parkingSummaryDays(parkingDaysLabel(days)),
      _clock(dailyFrom),
      _clock(dailyTo),
      switch (weeks) {
        1 => l10n.parkingSummaryPeriodOne,
        2 => l10n.parkingSummaryPeriodTwo,
        _ => l10n.parkingSummaryPeriodFour,
      },
      _windows().length,
    );
  }

  bool get _spaceDetailsChanged =>
      chosen != null &&
      (level.text.trim() != chosen!.level ||
          notes.text.trim() != chosen!.notes);

  Future<void> _save() async {
    if (saving || !form.currentState!.validate()) return;
    if (!describing && regular) {
      if (days.isEmpty) {
        setState(() => error = l10n.parkingErrorPickDay);
        return;
      }
      if (_windows().isEmpty) {
        setState(() => error = l10n.parkingErrorNoFutureWindow);
        return;
      }
    }
    if (!describing &&
        !regular &&
        (!end.isAfter(start) ||
            !end.isAfter(DateTime.now()) ||
            start.isBefore(
              DateTime.now().subtract(const Duration(minutes: 5)),
            ) ||
            start.isAfter(DateTime.now().add(const Duration(days: 90))) ||
            end.difference(start) > const Duration(days: 90))) {
      setState(() => error = l10n.parkingErrorInvalidRange);
      return;
    }
    setState(() {
      saving = true;
      error = null;
    });
    final ok = await widget.model.run(
      () => widget.details
          ? widget.model.repository.updateSpace(
              widget.space!.id,
              label.text,
              level.text,
              notes.text,
            )
          : _publish(),
    );
    if (!mounted) return;
    if (ok) {
      Navigator.pop(context, true);
    } else {
      setState(() {
        saving = false;
        error = widget.model.error;
      });
    }
  }

  /// One action: adds the space if it is new (or saves changed "where is
  /// it" notes on an existing one), then publishes when it is free.
  Future<void> _publish() async {
    final repo = widget.model.repository;
    final space = chosen;
    final String id;
    if (space != null) {
      id = space.id;
      if (_spaceDetailsChanged) {
        await repo.updateSpace(id, space.label, level.text, notes.text);
      }
    } else {
      id = createdId ??= await repo.addSpace(
        widget.model.buildingId,
        label.text,
        level.text,
        notes.text,
      );
    }
    if (regular) {
      await repo.publishSeries(id, _windows());
    } else {
      await repo.publish(id, start, end);
    }
  }

  String get _spaceName => chosen?.label ?? label.text.trim();

  Widget _step(int n, String title) => Padding(
    padding: const EdgeInsets.only(bottom: Space.s),
    child: Row(
      children: [
        CircleAvatar(
          radius: 13,
          backgroundColor: context.glass.chip,
          foregroundColor: context.glass.accent,
          child: Text(
            '$n',
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
          ),
        ),
        const SizedBox(width: Space.s),
        Expanded(
          child: Text(title, style: Theme.of(context).textTheme.titleMedium),
        ),
      ],
    ),
  );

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
              widget.details
                  ? l10n.parkingDetailsTitle(widget.space!.label)
                  : l10n.parkingShareMine,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: Space.s),
            Text(
              widget.details
                  ? l10n.parkingDetailsIntro(widget.apartment)
                  : l10n.parkingShareIntro,
              style: TextStyle(color: context.glass.muted),
            ),
            const SizedBox(height: Space.xxl),
            if (describing) ...[
              TextFormField(
                key: const Key('parking-label'),
                controller: label,
                enabled: !saving,
                maxLength: 20,
                decoration: InputDecoration(
                  labelText: l10n.parkingLabelOrMarkingField,
                  hintText: l10n.parkingLabelHint,
                ),
                validator: (v) => v == null || v.trim().isEmpty
                    ? l10n.parkingLabelOrMarkingRequired
                    : null,
              ),
              const SizedBox(height: Space.m),
              TextFormField(
                key: const Key('parking-level'),
                controller: level,
                enabled: !saving,
                maxLength: 20,
                decoration: InputDecoration(
                  labelText: l10n.parkingLevelOptionalField,
                  hintText: l10n.parkingLevelHint,
                ),
              ),
              const SizedBox(height: Space.m),
              TextFormField(
                key: const Key('parking-notes'),
                controller: notes,
                enabled: !saving,
                maxLength: 200,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: l10n.parkingFindItOptionalField,
                  hintText: l10n.parkingFindItHint,
                ),
              ),
            ] else ...[
              _step(1, l10n.parkingStepWhich),
              if (spaces.isNotEmpty && createdId == null)
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    for (final s in spaces)
                      ChoiceChip(
                        key: ValueKey('parking-pick-${s.id}'),
                        selected: chosen?.id == s.id,
                        onSelected: saving ? null : (_) => _choose(s),
                        label: Text(l10n.parkingSpaceName(s.label)),
                      ),
                    ChoiceChip(
                      key: const Key('parking-pick-new'),
                      selected: chosen == null,
                      onSelected: saving ? null : (_) => _choose(null),
                      label: Text(l10n.parkingOtherSpace),
                    ),
                  ],
                ),
              if (chosen == null) ...[
                if (spaces.isNotEmpty) const SizedBox(height: Space.m),
                TextFormField(
                  key: const Key('parking-label'),
                  controller: label,
                  enabled: !saving && createdId == null,
                  maxLength: 20,
                  onChanged: (_) => setState(() {}),
                  decoration: InputDecoration(
                    labelText: l10n.parkingNumberField,
                    hintText: l10n.parkingLabelHint,
                  ),
                  validator: (v) => v == null || v.trim().isEmpty
                      ? l10n.parkingNumberRequired
                      : null,
                ),
                Text(
                  l10n.parkingSavedForApartment(widget.apartment),
                  style: TextStyle(color: context.glass.muted, fontSize: 12),
                ),
              ],
              const SizedBox(height: Space.xxl),
              _step(2, l10n.parkingStepWhen),
              SegmentedButton<bool>(
                key: const Key('parking-mode'),
                showSelectedIcon: false,
                segments: [
                  ButtonSegment(
                    value: false,
                    icon: const Icon(Icons.flight_takeoff_rounded),
                    label: Text(l10n.parkingModeContinuous),
                    tooltip: l10n.parkingModeContinuousTooltip,
                  ),
                  ButtonSegment(
                    value: true,
                    icon: const Icon(Icons.event_repeat_rounded),
                    label: Text(l10n.parkingModeRegular),
                    tooltip: l10n.parkingModeRegularTooltip,
                  ),
                ],
                selected: {regular},
                onSelectionChanged: saving
                    ? null
                    : (v) => setState(() {
                        regular = v.first;
                        error = null;
                      }),
              ),
              const SizedBox(height: Space.m),
              if (!regular) ...[
                OutlinedButton.icon(
                  key: const Key('parking-start'),
                  onPressed: saving ? null : () => _pick(true),
                  icon: const Icon(Icons.event_available_outlined),
                  label: Text(l10n.parkingFromMoment(_dayAndTime(start))),
                ),
                const SizedBox(height: Space.s),
                OutlinedButton.icon(
                  key: const Key('parking-end'),
                  onPressed: saving ? null : () => _pick(false),
                  icon: const Icon(Icons.event_busy_outlined),
                  label: Text(l10n.parkingUntil(_dayAndTime(end))),
                ),
              ] else ...[
                Text(
                  l10n.parkingWhichDays,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: Space.xs),
                Row(
                  children: [
                    for (final d in parkingWeekOrder)
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 2),
                          child: _DayToggle(
                            key: ValueKey('parking-day-$d'),
                            letter: parkingDayLetters[d]!,
                            name: parkingDayNames[d]!,
                            selected: days.contains(d),
                            onTap: saving
                                ? null
                                : () => setState(() {
                                    days = {...days};
                                    days.contains(d)
                                        ? days.remove(d)
                                        : days.add(d);
                                  }),
                          ),
                        ),
                      ),
                  ],
                ),
                Wrap(
                  spacing: 4,
                  children: [
                    TextButton(
                      key: const Key('parking-days-workweek'),
                      onPressed: saving
                          ? null
                          : () => setState(() => days = {1, 2, 3, 4, 7}),
                      child: Text(l10n.parkingWorkweek),
                    ),
                    TextButton(
                      key: const Key('parking-days-all'),
                      onPressed: saving
                          ? null
                          : () => setState(() => days = {...parkingWeekOrder}),
                      child: Text(l10n.parkingEveryDay),
                    ),
                  ],
                ),
                const SizedBox(height: Space.s),
                Text(
                  l10n.parkingWhichHours,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: Space.xs),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        key: const Key('parking-daily-from'),
                        onPressed: saving ? null : () => _pickDaily(true),
                        child: Text(l10n.parkingFromClock(_clock(dailyFrom))),
                      ),
                    ),
                    const SizedBox(width: Space.s),
                    Expanded(
                      child: OutlinedButton(
                        key: const Key('parking-daily-to'),
                        onPressed: saving ? null : () => _pickDaily(false),
                        child: Text(l10n.parkingUntil(_clock(dailyTo))),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: Space.m),
                Text(
                  l10n.parkingHowLong,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: Space.xs),
                Wrap(
                  spacing: 8,
                  children: [
                    for (final e in weekChoices.entries)
                      ChoiceChip(
                        key: ValueKey('parking-weeks-${e.key}'),
                        selected: weeks == e.key,
                        onSelected: saving
                            ? null
                            : (_) => setState(() => weeks = e.key),
                        label: Text(e.value),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: Space.xxl),
              _step(3, l10n.parkingStepWhere),
              TextFormField(
                key: const Key('parking-level'),
                controller: level,
                enabled: !saving,
                maxLength: 20,
                decoration: InputDecoration(
                  labelText: l10n.parkingLevelField,
                  hintText: l10n.parkingLevelHint,
                ),
              ),
              const SizedBox(height: Space.s),
              TextFormField(
                key: const Key('parking-notes'),
                controller: notes,
                enabled: !saving,
                maxLength: 200,
                maxLines: 2,
                decoration: InputDecoration(
                  labelText: l10n.parkingNotesField,
                  hintText: l10n.parkingNotesHint,
                ),
              ),
              const SizedBox(height: Space.l),
              GlassPanel(
                key: const Key('parking-summary'),
                tone: GlassTone.accent,
                padding: const EdgeInsets.all(Space.l),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(
                      Icons.local_parking_rounded,
                      color: context.glass.accent,
                    ),
                    const SizedBox(width: Space.s),
                    Expanded(
                      child: Text(
                        l10n.parkingSummaryLine(
                          _spaceName.isEmpty
                              ? l10n.parkingSummaryTheSpace
                              : l10n.parkingSpaceName(_spaceName),
                          _summary,
                        ),
                        style: const TextStyle(height: 1.6),
                      ),
                    ),
                  ],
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
              key: const Key('parking-save'),
              onPressed: saving ? null : _save,
              child: Text(
                saving
                    ? l10n.commonSaving
                    : widget.details
                    ? l10n.parkingSaveDetails
                    : l10n.parkingPublish,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

@Preview(name: 'נייבור · חניון', size: Size(390, 844))
Widget parkingPreview() => MaterialApp(
  locale: const Locale('he'),
  supportedLocales: const [Locale('he')],
  localizationsDelegates: GlobalMaterialLocalizations.delegates,
  theme: buildingTheme(),
  home: Directionality(
    textDirection: TextDirection.rtl,
    child: Scaffold(
      body: GlassBackground(
        child: SafeArea(
          child: ParkingScreen(
            repository: _ParkingPreviewRepository(),
            buildingId: 'preview',
            apartment: '12',
          ),
        ),
      ),
    ),
  ),
);

class _ParkingPreviewRepository implements ParkingRepository {
  @override
  Future<ParkingSnapshot> load(String buildingId) async => ParkingSnapshot(
    offers: [
      ParkingOffer(
        id: 'preview',
        space: const ParkingSpace(
          id: 'preview',
          label: '24',
          level: '-1',
          notes: 'מימין למעלית',
        ),
        apartment: '8',
        startsAt: DateTime.now().add(const Duration(hours: 1)),
        endsAt: DateTime.now().add(const Duration(hours: 4)),
        canBook: true,
      ),
    ],
  );
  @override
  Future<String> addSpace(String b, String l, String level, String n) async =>
      throw StateError(tr.commonDesignPreviewOnly);
  @override
  Future<void> publish(String id, DateTime start, DateTime end) async =>
      throw StateError(tr.commonDesignPreviewOnly);
  @override
  Future<void> book(String id) async =>
      throw StateError(tr.commonDesignPreviewOnly);
  @override
  Future<void> cancel(String id) async =>
      throw StateError(tr.commonDesignPreviewOnly);
  @override
  Future<void> updateSpace(String id, String l, String level, String n) async =>
      throw StateError(tr.commonDesignPreviewOnly);
  @override
  Future<void> removeSpace(String id) async =>
      throw StateError(tr.commonDesignPreviewOnly);
  @override
  Future<void> publishSeries(String id, List<ParkingWindow> windows) async =>
      throw StateError(tr.commonDesignPreviewOnly);
  @override
  Future<List<ParkingOffer>> history(String buildingId) async => const [];
}

/// One weekday in the "which days" row: a full-height toggle that screen
/// readers announce by the day's full name.
class _DayToggle extends StatelessWidget {
  const _DayToggle({
    super.key,
    required this.letter,
    required this.name,
    required this.selected,
    required this.onTap,
  });
  final String letter, name;
  final bool selected;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {
    final t = context.glass;
    return Semantics(
      button: true,
      selected: selected,
      label: context.l10n.parkingDaySemantics(name),
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(Corners.chip),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          height: 48,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: selected ? t.accent : Colors.transparent,
            borderRadius: BorderRadius.circular(Corners.chip),
            border: Border.all(color: selected ? t.accent : t.rule),
          ),
          child: Text(
            letter,
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: selected ? t.onAccent : t.ink,
            ),
          ),
        ),
      ),
    );
  }
}
