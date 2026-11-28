import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shacheni_app/data/building/building_repository.dart';

import 'building_experience_test.dart' show harness;

void main() {
  testWidgets('without a building, every resident tab says how to join', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    final repo = LocalBuildingRepository(seed: false);
    final vm = BuildingViewModel(repo)..enter();
    addTearDown(vm.dispose);
    await tester.pumpWidget(harness(vm));
    await tester.pumpAndSettle();

    for (final (tab, what) in [
      (1, 'הפרסומים של השכנים'),
      (2, 'החניות שהשכנים משתפים'),
      (3, 'דמי הוועד והתשלומים של הבניין'),
    ]) {
      vm.navigate(tab);
      await tester.pumpAndSettle();
      expect(find.byKey(const Key('not-resident')), findsOneWidget);
      expect(find.text('עדיין לא הצטרפת לבניין'), findsOneWidget);
      expect(find.textContaining(what), findsOneWidget);
      expect(find.text('בקרוב'), findsNothing);
      expect(find.text('עוד אין כאן פרסומים'), findsNothing);
    }

    await tester.tap(find.byKey(const Key('not-resident-join')));
    await tester.pumpAndSettle();
    expect(find.byKey(const Key('join-code')), findsOneWidget);
    await tester.tapAt(const Offset(20, 20));
    await tester.pumpAndSettle();

    // Once a request is sent, the tabs say it is waiting for approval.
    repo.apply(repo.resolveCode('NEIGHBOR')!, '5');
    vm.navigate(1);
    await tester.pumpAndSettle();
    expect(find.text('הבקשה שלך ממתינה לאישור'), findsOneWidget);
    expect(find.byKey(const Key('not-resident-join')), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });
}
