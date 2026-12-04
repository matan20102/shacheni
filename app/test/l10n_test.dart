import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shacheni_app/app/language.dart';
import 'package:shacheni_app/data/building/building_repository.dart';
import 'package:shacheni_app/features/building/account_widgets.dart';
import 'package:shacheni_app/features/building/building_app.dart';
import 'package:shacheni_app/features/building/glass_widgets.dart';
import 'package:shacheni_app/features/building/invite_qr.dart';
import 'package:shacheni_app/l10n/l10n.dart';

Widget app(Locale locale) => MaterialApp(
  locale: locale,
  supportedLocales: AppLocalizations.supportedLocales,
  localizationsDelegates: appLocalizationsDelegates,
  home: const InvitePoster(name: 'הגפן 18', code: 'SH1234'),
);

void main() {
  testWidgets('a converted screen reads its text from the Hebrew file', (
    tester,
  ) async {
    await tester.pumpWidget(app(const Locale('he')));
    await tester.pumpAndSettle();
    expect(find.text('שכנים יקרים'), findsOneWidget);
    expect(find.textContaining('הצטרפו ל״הגפן 18״ בנייבור'), findsOneWidget);
  });

  testWidgets('the same screen follows another language', (tester) async {
    await tester.pumpWidget(app(const Locale('en')));
    await tester.pumpAndSettle();
    expect(find.text('Dear neighbors'), findsOneWidget);
    expect(find.text('שכנים יקרים'), findsNothing);
  });

  testWidgets('without the app around it a screen falls back to Hebrew', (
    tester,
  ) async {
    // No AppLocalizations delegate, as in a widget test of a single screen.
    await tester.pumpWidget(
      MaterialApp(home: Builder(builder: (c) => Text(c.l10n.tabHome))),
    );
    expect(find.text('הבית שלי'), findsOneWidget);
  });

  test('every language has exactly the texts of the Hebrew file', () {
    Set<String> keys(String file) =>
        (jsonDecode(File(file).readAsStringSync()) as Map<String, dynamic>).keys
            .where((k) => !k.startsWith('@'))
            .toSet();
    final hebrew = keys('lib/l10n/app_he.arb');
    for (final file in Directory('lib/l10n').listSync().whereType<File>()) {
      if (!file.path.endsWith('.arb')) continue;
      expect(keys(file.path), hebrew, reason: file.path);
    }
  });

  test('the app is offered in Hebrew and English', () {
    expect(appLocales, const [Locale('he'), Locale('en')]);
  });

  group('in English', () {
    final hebrew = RegExp('[֐-׿]');
    setUp(() => appLanguage.value = const Locale('en'));
    tearDown(() => appLanguage.value = const Locale('he'));

    Widget english(BuildingViewModel vm) => MaterialApp(
      locale: const Locale('en'),
      supportedLocales: appLocales,
      localizationsDelegates: appLocalizationsDelegates,
      theme: buildingTheme(),
      home: BuildingExperience(viewModel: vm),
    );

    // Every piece of text on screen, including tooltips and screen-reader labels.
    Set<String> shown(WidgetTester tester) => {
      for (final t in tester.widgetList<Text>(find.byType(Text)))
        t.data ?? t.textSpan?.toPlainText() ?? '',
      for (final t in tester.widgetList<Tooltip>(find.byType(Tooltip)))
        t.message ?? '',
      for (final s in tester.widgetList<Semantics>(find.byType(Semantics)))
        s.properties.label ?? '',
    };

    testWidgets('no Hebrew is left on any tab of a building', (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final repo = LocalBuildingRepository(seed: false);
      final home = repo.createBuilding('Oak House', 'Oak Street 18', '12', 2);
      repo.publish(home, 'Lost keys near the elevator', PostKind.notice);
      final vm = BuildingViewModel(repo)..enter();
      addTearDown(vm.dispose);
      await tester.pumpWidget(english(vm));
      for (var tab = 0; tab < 4; tab++) {
        vm.navigate(tab);
        await tester.pumpAndSettle();
        expect(
          shown(tester).where(hebrew.hasMatch),
          isEmpty,
          reason: 'tab $tab',
        );
      }
      expect(find.text('Building board'), findsWidgets);
      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('no Hebrew is left before joining a building', (tester) async {
      await tester.binding.setSurfaceSize(const Size(390, 844));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      final vm = BuildingViewModel(LocalBuildingRepository(seed: false))
        ..enter();
      addTearDown(vm.dispose);
      await tester.pumpWidget(english(vm));
      for (var tab = 0; tab < 4; tab++) {
        vm.navigate(tab);
        await tester.pumpAndSettle();
        expect(
          shown(tester).where(hebrew.hasMatch),
          isEmpty,
          reason: 'tab $tab',
        );
      }
      await tester.pumpWidget(const SizedBox());
    });
  });

  testWidgets('choosing English in the language picker switches the app', (
    tester,
  ) async {
    addTearDown(() => appLanguage.value = const Locale('he'));
    await tester.pumpWidget(
      ListenableBuilder(
        listenable: appLanguage,
        builder: (context, _) => MaterialApp(
          locale: appLanguage.value,
          supportedLocales: appLocales,
          localizationsDelegates: appLocalizationsDelegates,
          home: const Scaffold(body: LanguagePicker()),
        ),
      ),
    );
    expect(find.text('שפה'), findsOneWidget);
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(appLanguage.value, const Locale('en'));
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('שפה'), findsNothing);
  });
}
