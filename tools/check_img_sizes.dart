import 'dart:io';

void main() {
  final dir = Directory('marketing/final/screenshots');
  final files = dir.listSync().where((f) => f.path.endsWith('.png') && !f.path.endsWith('test.png'));
  for (final f in files) {
    final file = File(f.path);
    final bytes = file.readAsBytesSync();
    if (bytes.length < 24) { print('${f.path}: too small'); continue; }
    final w = bytes[16] << 24 | bytes[17] << 16 | bytes[18] << 8 | bytes[19];
    final h = bytes[20] << 24 | bytes[21] << 16 | bytes[22] << 8 | bytes[23];
    final name = f.path.split(RegExp(r'[/\\]')).last;
    print('$name: ${w}×${h} (${file.lengthSync()} bytes)');
  }
}
