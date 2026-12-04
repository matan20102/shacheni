import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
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

  test('only complete languages are offered to residents', () {
    expect(appLocales, const [Locale('he')]);
  });
}
