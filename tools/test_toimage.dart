import 'dart:io';
import 'dart:ui' as ui;
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('capture simple widget', (tester) async {
    final key = GlobalKey();
    await tester.binding.setSurfaceSize(const Size(200, 100));

    await tester.pumpWidget(
      RepaintBoundary(
        key: key,
        child: const MaterialApp(
          debugShowCheckedModeBanner: false,
          home: Scaffold(
            body: Center(child: Text('Hello Screenshot')),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pump();

    print('Widget rendered, capturing...');
    final boundary = key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 2.0);
    print('Image captured: ${image.width}x${image.height}');

    await tester.runAsync(() async {
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData != null) {
        final file = File('marketing/final/screenshots/test.png');
        await file.writeAsBytes(byteData.buffer.asUint8List());
        print('Saved to ${file.path}');
        print('SUCCESS');
      } else {
        print('byteData was null');
      }
    });
  });
}
