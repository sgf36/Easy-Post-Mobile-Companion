import 'package:easypost_mobile_companion/screens/home_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:easypost_mobile_companion/l10n/app_localizations.dart';

void main() {
  AppNav nav() => AppNav(
        current: Section.tracking,
        onSelect: (_) {},
        onUnpair: () async {},
      );

  Widget wrap(Widget child) => MaterialApp(
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: child,
      );

  testWidgets('phone flavour keeps a modal drawer', (tester) async {
    await tester.pumpWidget(wrap(AppScaffold(
      nav: nav(),
      forceSidebar: false,
      appBar: AppBar(title: const Text('Tracking')),
      body: const Text('body'),
    )));
    expect(find.byType(Drawer), findsNothing);
    expect(find.byType(NavigationToolbar), findsOneWidget);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(find.byType(Drawer), findsOneWidget);
    expect(find.text('Easy-Post Mobile'), findsOneWidget);
  });

  testWidgets('tablet flavour uses a permanent sidebar, not a drawer',
      (tester) async {
    await tester.pumpWidget(wrap(AppScaffold(
      nav: nav(),
      forceSidebar: true,
      appBar: AppBar(title: const Text('Tracking')),
      body: const Text('body'),
    )));
    expect(find.byType(Drawer), findsNothing);
    expect(find.byTooltip('Open navigation menu'), findsNothing);
    // Tests do not set --flavor, so the header still uses the phone short name.
    // The tell is the missing hamburger, not the string.
    expect(find.text('Easy-Post Mobile'), findsOneWidget);
    expect(find.text('body'), findsOneWidget);
  });
}
