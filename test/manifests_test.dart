import 'dart:convert';
import 'dart:io';

import 'package:easypost_mobile_companion/l10n/app_localizations.dart';
import 'package:easypost_mobile_companion/screens/home_shell.dart';
import 'package:easypost_mobile_companion/screens/manifests_screen.dart';
import 'package:easypost_mobile_companion/services/pairing_store.dart';
import 'package:easypost_mobile_companion/services/proxy_client.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:intl/date_symbol_data_local.dart';

void main() {
  test('search and manifest text is translated in every language', () {
    Map<String, dynamic> read(String path) =>
        jsonDecode(File(path).readAsStringSync()) as Map<String, dynamic>;
    final en = read('lib/l10n/app_en.arb');
    // Single words that are legitimately spelled as in English elsewhere.
    const shared = {'detailManifest', 'navManifests'};
    final keys = en.keys.where((k) =>
        !k.startsWith('@') &&
        !shared.contains(k) &&
        (k.startsWith('manifest') || k.startsWith('search')));
    final left = <String>[];
    for (final f in Directory('lib/l10n').listSync().whereType<File>()) {
      if (!f.path.endsWith('.arb') || f.path.endsWith('app_en.arb')) continue;
      final d = read(f.path);
      left.addAll(keys.where((k) => d[k] == en[k]).map((k) => '${f.path}: $k'));
    }
    expect(left, isEmpty);
  });

  testWidgets('the detail screen translates the status', (tester) async {
    await initializeDateFormatting('fr');
    final proxy = ProxyClient(
      httpClient: MockClient((req) async {
        expect(req.url.path, '/ep/scan_forms');
        return http.Response(
            jsonEncode({
              'scan_forms': [
                {
                  'id': 'sf_1',
                  'status': 'created',
                  'confirmation': '12345678',
                  'tracking_codes': ['TRK1'],
                  'created_at': '2026-12-01T10:00:00Z',
                }
              ],
              'has_more': false,
            }),
            200);
      }),
    );
    await tester.pumpWidget(MaterialApp(
      locale: const Locale('fr'),
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      home: ManifestsScreen(
        nav: AppNav(current: Section.manifests, onSelect: (_) {}, onUnpair: () async {}),
        creds: const PairingCredentials(
            deviceToken: 'd', kek: 'k', proxyUrl: 'https://proxy.test'),
        proxy: proxy,
      ),
    ));
    await tester.pumpAndSettle();
    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pumpAndSettle();
    expect(find.text('Créé'), findsOneWidget);
    expect(find.text('created'), findsNothing);
  });
}
