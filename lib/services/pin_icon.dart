import 'dart:ui' as ui;

import 'package:flutter/material.dart';

import '../models/tracker.dart';

/// Pin diameter in logical pixels, and the space each one takes.
const double pinSize = 34;
const double pinPitch = 36;

/// A status pin as a PNG, for the maps that Flutter does not draw itself.
Future<List<int>> pinPng(StatusStyle style, double scale) async {
  final recorder = ui.PictureRecorder();
  final canvas = Canvas(recorder)..scale(scale);
  const centre = Offset(pinSize / 2, pinSize / 2);
  canvas.drawCircle(centre, pinSize / 2, Paint()..color = Colors.white);
  canvas.drawCircle(centre, pinSize / 2 - 2, Paint()..color = style.color);
  final icon = TextPainter(
    textDirection: TextDirection.ltr,
    text: TextSpan(
      text: String.fromCharCode(style.icon.codePoint),
      style: TextStyle(
        fontFamily: style.icon.fontFamily,
        package: style.icon.fontPackage,
        fontSize: 18,
        color: Colors.white,
      ),
    ),
  )..layout();
  icon.paint(canvas, centre - Offset(icon.width / 2, icon.height / 2));
  final side = (pinSize * scale).round();
  final image = await recorder.endRecording().toImage(side, side);
  final data = await image.toByteData(format: ui.ImageByteFormat.png);
  image.dispose();
  return data!.buffer.asUint8List();
}
