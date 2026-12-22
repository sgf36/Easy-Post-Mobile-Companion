import 'package:flutter/services.dart' show appFlavor;

/// App-wide constants for Easy-Post on phones and tablets.
///
/// The tablet flavour is the desktop shipping console (own EasyPost keys).
/// The phone flavour is still the paired companion.
class Config {
  /// Fallback pairing/proxy backend. The pairing QR also carries its own proxy
  /// URL ("u"), which takes precedence; this is used for the reviewer demo path
  /// and as a default.
  static const String defaultProxyUrl =
      'https://easypost-mobile-proxy.sgf36.workers.dev';

  /// Tests set this when they cannot pass `--flavor tablet`.
  static bool? debugIsTablet;

  /// True only in the Android `tablet` product flavor, which ships as a
  /// separate Play listing. Flutter sets [appFlavor] from `--flavor`.
  static bool get isTabletBuild => debugIsTablet ?? appFlavor == 'tablet';

  /// Launcher, recents and pairing-screen name. A brand, so it is not
  /// translated — same rule as the carrier names.
  static String get productName => isTabletBuild
      ? 'Easy-Post for Tablets'
      : 'Easy-Post Mobile Companion';

  /// Drawer / sidebar header. The tablet name is too long for that column.
  static String get productNameShort =>
      isTabletBuild ? 'Easy-Post' : 'Easy-Post Mobile';

  /// Same code the phone companion redeems against the pairing proxy.
  /// On the tablet it enables in-process demo data, with no proxy call.
  static const String reviewCode = 'epmc-demo-7f3a9c2e';

  /// Capture / review shortcut: skip the key form and load demo data.
  static const bool tabletAutoDemo =
      bool.fromEnvironment('TABLET_AUTO_DEMO', defaultValue: false);
}
