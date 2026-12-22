import 'package:flutter/services.dart' show appFlavor;

/// App-wide constants for Easy-Post on phones and tablets.
class Config {
  /// Fallback pairing/proxy backend. The pairing QR also carries its own proxy
  /// URL ("u"), which takes precedence; this is used for the reviewer demo path
  /// and as a default.
  static const String defaultProxyUrl =
      'https://easypost-mobile-proxy.sgf36.workers.dev';

  /// True only in the Android `tablet` product flavor, which ships as a
  /// separate Play listing. Flutter sets [appFlavor] from `--flavor`.
  static bool get isTabletBuild => appFlavor == 'tablet';

  /// Launcher, recents and pairing-screen name. A brand, so it is not
  /// translated — same rule as the carrier names.
  static String get productName => isTabletBuild
      ? 'Easy-Post for Tablets'
      : 'Easy-Post Mobile Companion';

  /// Drawer / sidebar header. The tablet name is too long for that column.
  static String get productNameShort =>
      isTabletBuild ? 'Easy-Post' : 'Easy-Post Mobile';
}
