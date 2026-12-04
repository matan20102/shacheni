import '../../l10n/l10n.dart';
import 'parking_repository.dart';

/// In-memory counterpart for previews/tests; never connected to the hosted database.
class ParkingMemoryStore {
  int next = 0;
  final _spaces =
      <String, ({String building, String apartment, ParkingSpace space})>{};
  final _offers = <String, _MemoryOffer>{};
  final _removed = <String>{};
}

class _MemoryOffer {
  _MemoryOffer(this.id, this.spaceId, this.start, this.end);
  final String id, spaceId;
  final DateTime start, end;
  String status = 'available', booker = '', name = '', bookingStatus = '';
}

class LocalParkingRepository implements ParkingRepository {
  LocalParkingRepository({
    required this.apartmentFor,
    this.userId = 'self',
    String? name,
    ParkingMemoryStore? store,
  }) : name = name ?? tr.commonMe,
       store = store ?? ParkingMemoryStore();
  final String? Function(String buildingId) apartmentFor;
  final String userId, name;
  final ParkingMemoryStore store;
  String _apartment(String b) =>
      apartmentFor(b) ?? (throw StateError(tr.commonNoBuildingAccess));
  @override
  Future<ParkingSnapshot> load(String buildingId) async {
    final a = _apartment(buildingId);
    final spaces = store._spaces.entries
        .where((e) => !store._removed.contains(e.key))
        .map((e) => e.value)
        .where((s) => s.building == buildingId);
    final offers = <ParkingOffer>[];
    for (final o in store._offers.values) {
      final s = store._spaces[o.spaceId]!;
      if (s.building != buildingId || !o.end.isAfter(DateTime.now())) continue;
      final own = s.apartment == a, mine = o.booker == userId;
      if (!own && !mine && o.status != 'available') continue;
      offers.add(
        ParkingOffer(
          id: o.id,
          space: s.space,
          apartment: s.apartment,
          startsAt: o.start,
          endsAt: o.end,
          status: o.status,
          ownSpace: own,
          myBooking: mine,
          bookingStatus: own || mine ? o.bookingStatus : '',
          bookerName: own || mine ? o.name : '',
          canBook: !own && o.status == 'available',
          canCancel:
              o.status != 'cancelled' &&
              (own || (mine && o.bookingStatus == 'confirmed')),
        ),
      );
    }
    offers.sort((a, b) => a.startsAt.compareTo(b.startsAt));
    return ParkingSnapshot(
      spaces: List.unmodifiable(
        spaces.where((s) => s.apartment == a).map((s) => s.space),
      ),
      offers: List.unmodifiable(offers),
    );
  }

  @override
  Future<String> addSpace(
    String buildingId,
    String label,
    String level,
    String notes,
  ) async {
    final apartment = _apartment(buildingId);
    if (label.trim().isEmpty ||
        label.trim().length > 20 ||
        level.length > 20 ||
        notes.length > 200) {
      throw StateError(tr.parkingErrorCheckSpaceDetails);
    }
    if (_labelTaken(buildingId, label)) throw StateError('PARKING_LABEL_TAKEN');
    final id = 'space-${++store.next}';
    store._spaces[id] = (
      building: buildingId,
      apartment: apartment,
      space: ParkingSpace(
        id: id,
        label: label.trim(),
        level: level.trim(),
        notes: notes.trim(),
      ),
    );
    return id;
  }

  bool _labelTaken(String buildingId, String label, {String? except}) =>
      store._spaces.entries.any(
        (e) =>
            e.key != except &&
            !store._removed.contains(e.key) &&
            e.value.building == buildingId &&
            e.value.space.label.toLowerCase() == label.trim().toLowerCase(),
      );

  ({String building, String apartment, ParkingSpace space}) _owned(
    String spaceId,
  ) {
    final s = store._spaces[spaceId];
    if (s == null ||
        store._removed.contains(spaceId) ||
        _apartment(s.building) != s.apartment) {
      throw StateError(tr.commonNoPermission);
    }
    return s;
  }

  @override
  Future<void> updateSpace(
    String spaceId,
    String label,
    String level,
    String notes,
  ) async {
    final s = _owned(spaceId);
    if (label.trim().isEmpty ||
        label.trim().length > 20 ||
        level.length > 20 ||
        notes.length > 200) {
      throw StateError(tr.parkingErrorCheckSpaceDetails);
    }
    if (_labelTaken(s.building, label, except: spaceId)) {
      throw StateError('PARKING_LABEL_TAKEN');
    }
    store._spaces[spaceId] = (
      building: s.building,
      apartment: s.apartment,
      space: ParkingSpace(
        id: spaceId,
        label: label.trim(),
        level: level.trim(),
        notes: notes.trim(),
      ),
    );
  }

  @override
  Future<void> removeSpace(String spaceId) async {
    _owned(spaceId);
    final now = DateTime.now();
    final open = store._offers.values.where(
      (o) => o.spaceId == spaceId && o.end.isAfter(now),
    );
    if (open.any((o) => o.status == 'booked')) {
      throw StateError('PARKING_HAS_BOOKING');
    }
    for (final o in open) {
      if (o.status == 'available') o.status = 'cancelled';
    }
    store._removed.add(spaceId);
  }

  @override
  Future<void> publishSeries(
    String spaceId,
    List<ParkingWindow> windows,
  ) async {
    if (windows.isEmpty || windows.length > 31) {
      throw StateError(tr.parkingErrorCheckInput);
    }
    final before = Map.of(store._offers);
    try {
      for (final w in windows) {
        await publish(spaceId, w.start, w.end);
      }
    } catch (_) {
      store._offers
        ..clear()
        ..addAll(before);
      rethrow;
    }
  }

  @override
  Future<List<ParkingOffer>> history(String buildingId) async {
    final a = _apartment(buildingId);
    final now = DateTime.now();
    final rows = <ParkingOffer>[];
    for (final o in store._offers.values) {
      final s = store._spaces[o.spaceId]!;
      final own = s.apartment == a, mine = o.booker == userId;
      if (s.building != buildingId || !(own || mine)) continue;
      if (o.end.isAfter(now) && o.status != 'cancelled') continue;
      rows.add(
        ParkingOffer(
          id: o.id,
          space: s.space,
          apartment: s.apartment,
          startsAt: o.start,
          endsAt: o.end,
          status: o.status,
          ownSpace: own,
          bookingStatus: o.bookingStatus,
          bookerName: o.name,
        ),
      );
    }
    rows.sort((x, y) => y.startsAt.compareTo(x.startsAt));
    return List.unmodifiable(rows);
  }

  @override
  Future<void> publish(String spaceId, DateTime start, DateTime end) async {
    _owned(spaceId);
    final now = DateTime.now();
    if (start.isBefore(now.subtract(const Duration(minutes: 5))) ||
        start.isAfter(now.add(const Duration(days: 90))) ||
        !end.isAfter(start) ||
        !end.isAfter(now) ||
        end.difference(start) > const Duration(days: 90)) {
      throw StateError('INVALID_TIME_RANGE');
    }
    if (store._offers.values.any(
      (o) =>
          o.spaceId == spaceId &&
          o.status != 'cancelled' &&
          start.isBefore(o.end) &&
          end.isAfter(o.start),
    )) {
      throw StateError('PARKING_OVERLAP');
    }
    final id = 'offer-${++store.next}';
    store._offers[id] = _MemoryOffer(id, spaceId, start, end);
  }

  @override
  Future<void> book(String offerId) async {
    final o = store._offers[offerId]!;
    final s = store._spaces[o.spaceId]!;
    if (_apartment(s.building) == s.apartment) throw StateError('OWN_PARKING');
    if (!o.end.isAfter(DateTime.now())) throw StateError('PARKING_EXPIRED');
    if (o.status == 'booked' && o.booker == userId) return;
    if (o.status != 'available') throw StateError('PARKING_UNAVAILABLE');
    o.status = 'booked';
    o.booker = userId;
    o.name = name;
    o.bookingStatus = 'confirmed';
  }

  @override
  Future<void> cancel(String offerId) async {
    final o = store._offers[offerId]!;
    final s = store._spaces[o.spaceId]!;
    final own = _apartment(s.building) == s.apartment;
    if (!own && (o.booker != userId || o.bookingStatus != 'confirmed')) {
      throw StateError(tr.commonNoPermission);
    }
    if (!o.end.isAfter(DateTime.now())) throw StateError('PARKING_EXPIRED');
    o.status = own ? 'cancelled' : 'available';
    if (o.booker.isNotEmpty) o.bookingStatus = 'cancelled';
  }
}
