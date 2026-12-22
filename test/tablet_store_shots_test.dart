import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:easypost_mobile_companion/config.dart';
import 'package:easypost_mobile_companion/l10n/app_localizations.dart';
import 'package:easypost_mobile_companion/screens/create_shipment_screen.dart';
import 'package:easypost_mobile_companion/screens/dashboard_screen.dart';
import 'package:easypost_mobile_companion/screens/home_shell.dart';
import 'package:easypost_mobile_companion/services/demo_api.dart';
import 'package:easypost_mobile_companion/services/direct_proxy.dart';
import 'package:easypost_mobile_companion/services/ep_credentials.dart';
import 'package:easypost_mobile_companion/services/pairing_store.dart';
import 'package:easypost_mobile_companion/theme.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

const bool _write =
    bool.fromEnvironment('STORE_SHOTS', defaultValue: false);

const _dummy = PairingCredentials(deviceToken: '', kek: '', proxyUrl: '');

AppNav _nav(Section current) => AppNav(
      current: current,
      onSelect: (_) {},
      onUnpair: () async {},
    );

Future<void> _shot(WidgetTester tester, String name) async {
  if (!_write) return;
  for (var i = 0; i < 8; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
  final boundary = tester.renderObject<RenderRepaintBoundary>(
      find.byType(RepaintBoundary).first);
  final image = await boundary
      .toImage(pixelRatio: 1)
      .timeout(const Duration(seconds: 15));
  final bytes = await image.toByteData(format: ui.ImageByteFormat.png);
  final dir = Directory('store/play-tablet-shots');
  dir.createSync(recursive: true);
  File('${dir.path}/$name.png').writeAsBytesSync(bytes!.buffer.asUint8List());
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues({});

  setUp(() => Config.debugIsTablet = true);
  tearDown(() => Config.debugIsTablet = null);

  Widget wrap(Widget child) => MaterialApp(
        theme: Brand.theme(),
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        locale: const Locale('en'),
        home: RepaintBoundary(child: child),
      );

  Future<void> size(WidgetTester tester, Size s) async {
    tester.view.physicalSize = s;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('10-inch shots', (tester) async {
    const ten = Size(1920, 1200);
    await size(tester, ten);

    final api = DemoEasyPostApi();
    await tester.pumpWidget(wrap(CreateShipmentScreen(
      nav: _nav(Section.createShipment),
      api: api,
      creds: const EpCredentials(testKey: DemoEasyPostApi.key),
    )));
    await _shot(tester, '10-02-create');

    await tester.pumpWidget(wrap(DashboardScreen(
      nav: _nav(Section.dashboard),
      creds: _dummy,
      proxy: DirectProxyClient(api),
      mode: 'test',
    )));
    await tester.pump(const Duration(milliseconds: 200));
    await _shot(tester, '10-03-dashboard');
    expect(find.byType(RepaintBoundary), findsWidgets);
  }, skip: !_write);

  testWidgets('7-inch shots', (tester) async {
    const seven = Size(1280, 800);
    await size(tester, seven);
    final api = DemoEasyPostApi();

    await tester.pumpWidget(wrap(CreateShipmentScreen(
      nav: _nav(Section.createShipment),
      api: api,
      creds: const EpCredentials(testKey: DemoEasyPostApi.key),
    )));
    await _shot(tester, '07-01-create');

    await tester.pumpWidget(wrap(DashboardScreen(
      nav: _nav(Section.dashboard),
      creds: _dummy,
      proxy: DirectProxyClient(api),
      mode: 'test',
    )));
    await tester.pump(const Duration(milliseconds: 200));
    await _shot(tester, '07-02-dashboard');
    expect(find.byType(RepaintBoundary), findsWidgets);
  }, skip: !_write);
}
