import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../l10n/app_localizations.dart';
import '../models/tracker.dart';
import '../services/journey.dart';
import '../services/pin_icon.dart';

/// Whether this build has a map of its own: Apple's on iPhone, and Google's on
/// Android when the build was given a key for it.
bool get hasNativeMap =>
    !kIsWeb &&
    (defaultTargetPlatform == TargetPlatform.iOS ||
        (defaultTargetPlatform == TargetPlatform.android &&
            const bool.fromEnvironment('GOOGLE_MAPS')));

/// Apple Maps or Google Maps showing [pins].
class NativeJourneyMap extends StatefulWidget {
  final List<JourneyPin> pins;
  const NativeJourneyMap({super.key, required this.pins});

  @override
  State<NativeJourneyMap> createState() => _NativeJourneyMapState();
}

class _NativeJourneyMapState extends State<NativeJourneyMap> {
  static const _view = 'easypost/journey_map';
  Map<String, Object?>? _params;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_params == null) _prepare();
  }

  Future<void> _prepare() async {
    final t = AppLocalizations.of(context);
    final scale = MediaQuery.devicePixelRatioOf(context);
    final line = Theme.of(context).colorScheme.primary.toARGB32() & 0xFFFFFF;
    final pins = [
      for (final p in widget.pins)
        {
          'lat': p.point.latitude,
          'lon': p.point.longitude,
          'title': statusLabel(t, p.event.status),
          'detail': [
            p.event.locationLabel,
            formatDateTime(p.event.datetime, t.localeName),
          ].where((s) => s != null && s.isNotEmpty).join(' · '),
          'offset': (p.slot - (p.slots - 1) / 2) * pinPitch,
          'icon': await pinPng(statusStyle(p.event.status), scale),
        },
    ];
    if (mounted) {
      setState(() => _params = {'pins': pins, 'line': line, 'scale': scale});
    }
  }

  @override
  Widget build(BuildContext context) {
    final params = _params;
    if (params == null) return const SizedBox.expand();
    const codec = StandardMessageCodec();
    final gestures = <Factory<OneSequenceGestureRecognizer>>{
      Factory<OneSequenceGestureRecognizer>(EagerGestureRecognizer.new),
    };
    return defaultTargetPlatform == TargetPlatform.iOS
        ? UiKitView(
            viewType: _view,
            creationParams: params,
            creationParamsCodec: codec,
            gestureRecognizers: gestures,
          )
        : AndroidView(
            viewType: _view,
            creationParams: params,
            creationParamsCodec: codec,
            gestureRecognizers: gestures,
          );
  }
}
