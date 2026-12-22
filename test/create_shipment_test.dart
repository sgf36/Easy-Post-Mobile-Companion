import 'package:easypost_mobile_companion/screens/create_shipment_screen.dart';
import 'package:easypost_mobile_companion/screens/home_shell.dart';
import 'package:easypost_mobile_companion/services/demo_api.dart';
import 'package:easypost_mobile_companion/services/ep_credentials.dart';
import 'package:easypost_mobile_companion/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Create Shipment builds with no rates (const empty list)',
      (tester) async {
    await tester.pumpWidget(MaterialApp(
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      locale: const Locale('en'),
      home: CreateShipmentScreen(
        nav: AppNav(
          current: Section.createShipment,
          onSelect: (_) {},
          onUnpair: () async {},
        ),
        api: DemoEasyPostApi(),
        creds: const EpCredentials(testKey: DemoEasyPostApi.key),
      ),
    ));
    await tester.pump();
    expect(find.byType(CreateShipmentScreen), findsOneWidget);
    expect(tester.takeException(), isNull);
    expect(find.text('Create Shipment'), findsWidgets);
  });
}
