import 'dart:async';
import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('composite_marketing_images', (tester) async {
    print('Loading screenshots...');
    final images = await _loadImages(tester);
    if (images.length < 4) {
      print('ERROR: need at least 4 screenshots, found ${images.length}');
      return;
    }

    await _compositeCover(tester, images);
    await _compositeThumbnail(tester, images);
    await _compositeBanner(tester, images);
    await _compositeSocialPreview(tester, images);
    print('\nAll 4 marketing images saved to marketing/final/');
  });
}

const _sd = 'marketing/final/screenshots';
const _od = 'marketing/final';

Future<Map<String, ui.Image>> _loadImages(WidgetTester tester) async {
  final result = await tester.runAsync(() async {
    final m = <String, ui.Image>{};
    final names = [
      '01_login_light.png', '02_login_dark.png', '03_register.png',
      '04_forgot_password.png', '05_otp.png', '06_phone_auth.png',
      '07_email_verification.png', '08_components.png', '09_tablet.png',
      '10_desktop.png',
    ];
    for (final name in names) {
      final f = File('$_sd/$name');
      if (!await f.exists()) { print('  SKIP $name (not found)'); continue; }
      final bytes = await f.readAsBytes();
      final c = Completer<ui.Image>();
      ui.decodeImageFromList(bytes, (img) => c.complete(img));
      m[name] = await c.future;
      print('  Loaded $name (${m[name]!.width}x${m[name]!.height})');
    }
    return m;
  });
  return result!;
}

ui.Paragraph _p(String text, {double fs = 24, FontWeight? fw, Color? c, ui.TextAlign ta = ui.TextAlign.center}) {
  final s = ui.ParagraphStyle(textAlign: ta, fontSize: fs, fontWeight: fw ?? FontWeight.normal);
  final ts = ui.TextStyle(color: c ?? Colors.white, fontSize: fs, fontWeight: fw ?? FontWeight.normal);
  final b = ui.ParagraphBuilder(s)..pushStyle(ts)..addText(text);
  return b.build();
}

void _bg(Canvas c, int w, int h) {
  c.drawRect(
    ui.Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble()),
    Paint()..shader = ui.Gradient.linear(
      Offset(0, 0), Offset(w.toDouble(), h.toDouble()),
      [const Color(0xFF0F0C29), const Color(0xFF24243E)],
    ),
  );
  // Decor blur blobs
  final bp = Paint()..maskFilter = const MaskFilter.blur(BlurStyle.normal, 100);
  bp.shader = ui.Gradient.radial(Offset(w * 0.15, h * 0.2), 200,
      [const Color(0xFF6C63FF).withOpacity(0.12), Colors.transparent]);
  c.drawCircle(Offset(w * 0.15, h * 0.2), 200, bp);
  bp.shader = ui.Gradient.radial(Offset(w * 0.85, h * 0.85), 250,
      [const Color(0xFF00D9FF).withOpacity(0.08), Colors.transparent]);
  c.drawCircle(Offset(w * 0.85, h * 0.85), 250, bp);
  bp.shader = ui.Gradient.radial(Offset(w * 0.5, h * 0.5), 150,
      [const Color(0xFF6C63FF).withOpacity(0.06), Colors.transparent]);
  c.drawCircle(Offset(w * 0.5, h * 0.5), 150, bp);
}

void _frame(Canvas c, ui.Image img, double cx, double cy, double s) {
  final pw = 360 * s, ph = 780 * s, cr = 32 * s;
  // Shadow
  final sp = Paint()..color = Colors.black.withOpacity(0.35)..maskFilter = const MaskFilter.blur(BlurStyle.normal, 18);
  c.drawRRect(RRect.fromRectAndRadius(
    Rect.fromCenter(center: Offset(cx, cy + 4 * s), width: pw, height: ph),
    Radius.circular(cr + s)), sp);
  // Body
  c.drawRRect(RRect.fromRectAndRadius(
    Rect.fromCenter(center: Offset(cx, cy), width: pw, height: ph),
    Radius.circular(cr)), Paint()..color = const Color(0xFF1A1A2E));
  // Screen area
  final bz = 6 * s, sw = pw - 2 * bz, sh = ph - 2 * bz;
  c.save();
  c.clipRRect(RRect.fromRectAndRadius(
    Rect.fromCenter(center: Offset(cx, cy), width: sw, height: sh),
    Radius.circular(cr - bz)));
  final iw = img.width.toDouble(), ih = img.height.toDouble();
  final sx = sw / iw, sy = sh / ih;
  final sc = sx > sy ? sx : sy;
  c.drawImageRect(img, ui.Rect.fromLTWH(0, 0, iw, ih),
    ui.Rect.fromLTWH(cx - iw * sc / 2, cy - ih * sc / 2, iw * sc, ih * sc), Paint());
  c.restore();
  // Camera dot
  c.drawCircle(Offset(cx, cy - ph / 2 + 14 * s), 3 * s, Paint()..color = const Color(0xFF2D2D44));
  // Border highlight
  final bp = Paint()..style = PaintingStyle.stroke..strokeWidth = 1.5 * s
    ..shader = ui.Gradient.linear(Offset(0, cy - ph / 2), Offset(0, cy + ph / 2), [
      Colors.white.withOpacity(0.2), Colors.white.withOpacity(0.05)]);
  c.drawRRect(RRect.fromRectAndRadius(
    Rect.fromCenter(center: Offset(cx, cy), width: pw, height: ph),
    Radius.circular(cr)), bp);
}

Future<ui.Image> _render(int w, int h, void Function(Canvas) draw) async {
  final r = ui.PictureRecorder();
  draw(Canvas(r, ui.Rect.fromLTWH(0, 0, w.toDouble(), h.toDouble())));
  return (r.endRecording()).toImage(w, h);
}

Future<void> _save(WidgetTester t, ui.Image img, String path) async {
  final _ = await t.runAsync(() async {
    final bd = await img.toByteData(format: ui.ImageByteFormat.png);
    if (bd != null) await File(path).writeAsBytes(bd.buffer.asUint8List());
  });
}

Future<void> _compositeCover(WidgetTester t, Map<String, ui.Image> imgs) async {
  const w = 1920, h = 1080;
  final img = await _render(w, h, (c) {
    _bg(c, w, h);
    // Side phones behind main
    _frame(c, imgs['03_register.png']!, w / 2 - 280, 570, 0.42);
    _frame(c, imgs['02_login_dark.png']!, w / 2 + 280, 570, 0.42);
    // Main phone
    _frame(c, imgs['01_login_light.png']!, w / 2, 510, 0.64);
    // Text
    final t1 = _p('Modern Auth UI Kit', fs: 62, fw: FontWeight.bold);
    t1.layout(const ui.ParagraphConstraints(width: 1200));
    c.drawParagraph(t1, Offset((w - 1200) / 2, 70));
    final t2 = _p('Premium Flutter Authentication Screens & Components', fs: 24, c: Colors.white.withOpacity(0.75));
    t2.layout(const ui.ParagraphConstraints(width: 1000));
    c.drawParagraph(t2, Offset((w - 1000) / 2, 155));
    // Badges
    final t3 = _p('10 Screens  \u2726  20+ Widgets  \u2726  Light & Dark Mode  \u2726  MIT Licensed', fs: 17, c: Colors.white.withOpacity(0.65));
    t3.layout(const ui.ParagraphConstraints(width: 1200));
    c.drawParagraph(t3, Offset((w - 1200) / 2, 870));
    final t4 = _p('v1.0.0  \u2022  Flutter 3.38  \u2022  Dart 3.10', fs: 14, c: Colors.white.withOpacity(0.4));
    t4.layout(const ui.ParagraphConstraints(width: 600));
    c.drawParagraph(t4, Offset((w - 600) / 2, 918));
  });
  await _save(t, img, '$_od/cover.png');
  print('  cover.png ${w}x$h');
  img.dispose();
}

Future<void> _compositeThumbnail(WidgetTester t, Map<String, ui.Image> imgs) async {
  const w = 600, h = 600;
  final img = await _render(w, h, (c) {
    _bg(c, w, h);
    _frame(c, imgs['01_login_light.png']!, w / 2, 280, 0.48);
    final t1 = _p('Modern Auth UI Kit', fs: 22, fw: FontWeight.bold);
    t1.layout(const ui.ParagraphConstraints(width: 500));
    c.drawParagraph(t1, Offset((w - 500) / 2, 510));
  });
  await _save(t, img, '$_od/thumbnail.png');
  print('  thumbnail.png ${w}x$h');
  img.dispose();
}

Future<void> _compositeBanner(WidgetTester t, Map<String, ui.Image> imgs) async {
  const w = 1600, h = 600;
  final img = await _render(w, h, (c) {
    _bg(c, w, h);
    // Title left
    final t1 = _p('Modern Auth UI Kit', fs: 38, fw: FontWeight.bold, ta: ui.TextAlign.left);
    t1.layout(const ui.ParagraphConstraints(width: 500));
    c.drawParagraph(t1, Offset(80, 100));
    final t2 = _p('Premium Flutter Authentication\nScreens & Components', fs: 17, c: Colors.white.withOpacity(0.7), ta: ui.TextAlign.left);
    t2.layout(const ui.ParagraphConstraints(width: 500));
    c.drawParagraph(t2, Offset(80, 172));
    final t3 = _p('10 Screens  \u2022  20+ Widgets  \u2022  MIT Licensed', fs: 14, c: Colors.white.withOpacity(0.5), ta: ui.TextAlign.left);
    t3.layout(const ui.ParagraphConstraints(width: 500));
    c.drawParagraph(t3, Offset(80, 260));
    // 3 phones right
    _frame(c, imgs['01_login_light.png']!, 900, h / 2, 0.48);
    _frame(c, imgs['03_register.png']!, 1100, h / 2, 0.48);
    _frame(c, imgs['02_login_dark.png']!, 1300, h / 2, 0.48);
  });
  await _save(t, img, '$_od/banner.png');
  print('  banner.png ${w}x$h');
  img.dispose();
}

Future<void> _compositeSocialPreview(WidgetTester t, Map<String, ui.Image> imgs) async {
  const w = 1200, h = 630;
  final img = await _render(w, h, (c) {
    _bg(c, w, h);
    // Text left
    final t1 = _p('Modern Auth UI Kit', fs: 40, fw: FontWeight.bold, ta: ui.TextAlign.left);
    t1.layout(const ui.ParagraphConstraints(width: 550));
    c.drawParagraph(t1, Offset(70, 110));
    final t2 = _p('Premium Flutter Authentication\nScreens & Components', fs: 18, c: Colors.white.withOpacity(0.75), ta: ui.TextAlign.left);
    t2.layout(const ui.ParagraphConstraints(width: 550));
    c.drawParagraph(t2, Offset(70, 185));
    final t3 = _p('\u2726 10 Screens\n\u2726 20+ Widgets\n\u2726 Light & Dark Mode\n\u2726 MIT Licensed', fs: 15, c: Colors.white.withOpacity(0.55), ta: ui.TextAlign.left);
    t3.layout(const ui.ParagraphConstraints(width: 400));
    c.drawParagraph(t3, Offset(70, 275));
    // Phone right
    _frame(c, imgs['01_login_light.png']!, 880, h / 2, 0.50);
  });
  await _save(t, img, '$_od/social_preview.png');
  print('  social_preview.png ${w}x$h');
  img.dispose();
}
