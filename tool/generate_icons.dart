import 'dart:io';
import 'dart:math';
import 'package:image/image.dart';
import 'package:path/path.dart' as p;

void main() {
  final scriptDir = File.fromUri(Platform.script).parent.parent.path;
  final iconsDir = p.join(scriptDir, 'assets', 'icons');
  Directory(iconsDir).createSync(recursive: true);

  final size = 1024;
  final bg = ColorRgba8(26, 26, 46, 255);
  final accent = ColorRgba8(230, 57, 70, 255);
  final white = ColorRgba8(255, 255, 255, 255);
  final gold = ColorRgba8(255, 195, 0, 255);

  final image = Image(width: size, height: size);
  fill(image, color: bg);

  final cx = size ~/ 2;
  final cy = size ~/ 2 - 20;

  drawSoundWaves(image, cx, cy, size, accent);
  drawTuningFork(image, cx, cy, size, white);
  drawHzText(image, cx, cy, size, gold);

  File(p.join(iconsDir, 'app_icon.png')).writeAsBytesSync(encodePng(image));
  print('Generated app_icon.png');

  final fgImage = Image(width: size, height: size);
  fill(fgImage, color: ColorRgba8(0, 0, 0, 0));

  drawSoundWaves(fgImage, cx, cy, size, accent);
  drawTuningFork(fgImage, cx, cy, size, white);
  drawHzText(fgImage, cx, cy, size, gold);

  File(p.join(iconsDir, 'app_icon_foreground.png'))
      .writeAsBytesSync(encodePng(fgImage));
  print('Generated app_icon_foreground.png');

  final splashSize = 512;
  final splashImage = Image(width: splashSize, height: splashSize);
  fill(splashImage, color: ColorRgba8(0, 0, 0, 0));

  final scx = splashSize ~/ 2;
  final scy = splashSize ~/ 2;

  drawSoundWaves(splashImage, scx, scy, splashSize, accent);
  drawTuningFork(splashImage, scx, scy, splashSize, white);
  drawHzText(splashImage, scx, scy, splashSize, gold);

  File(p.join(iconsDir, 'splash_icon.png'))
      .writeAsBytesSync(encodePng(splashImage));
  print('Generated splash_icon.png');

  print('All icons generated successfully!');
}

void drawSoundWaves(Image image, int cx, int cy, int size, ColorRgba8 color) {
  final waveRadii = [0.28, 0.22, 0.16];
  for (final ratio in waveRadii) {
    final radius = (size * ratio).round();
    final waveColor = ColorRgba8(color.r.toInt(), color.g.toInt(), color.b.toInt(), 60);
    for (var i = 0; i < 3; i++) {
      drawCircle(
        image,
        x: cx,
        y: cy,
        radius: radius + i,
        color: waveColor,
      );
    }
  }
}

void drawTuningFork(Image image, int cx, int cy, int size, ColorRgba8 color) {
  final forkWidth = (size * 0.04).round();
  final forkHeight = (size * 0.30).round();
  final prongSpacing = (size * 0.08).round();
  final handleWidth = (size * 0.025).round();
  final handleHeight = (size * 0.15).round();

  final forkTop = cy - forkHeight ~/ 2;
  final forkBottom = cy + forkHeight ~/ 2;

  drawRect(
    image,
    x1: cx - prongSpacing - forkWidth,
    y1: forkTop,
    x2: cx - prongSpacing,
    y2: forkBottom - forkHeight ~/ 4,
    color: color,
  );

  drawRect(
    image,
    x1: cx + prongSpacing,
    y1: forkTop,
    x2: cx + prongSpacing + forkWidth,
    y2: forkBottom - forkHeight ~/ 4,
    color: color,
  );

  drawRect(
    image,
    x1: cx - prongSpacing - forkWidth,
    y1: forkBottom - forkHeight ~/ 4,
    x2: cx + prongSpacing + forkWidth,
    y2: forkBottom - forkHeight ~/ 4 + forkWidth,
    color: color,
  );

  drawRect(
    image,
    x1: cx - handleWidth,
    y1: forkBottom - forkHeight ~/ 4 + forkWidth,
    x2: cx + handleWidth,
    y2: forkBottom - forkHeight ~/ 4 + forkWidth + handleHeight,
    color: color,
  );
}

void drawHzText(Image image, int cx, int cy, int size, ColorRgba8 color) {
  final textY = cy + (size * 0.30).round();

  drawString(
    image,
    'HzSeek',
    font: arial24,
    x: cx - 72,
    y: textY,
    color: color,
  );
}
