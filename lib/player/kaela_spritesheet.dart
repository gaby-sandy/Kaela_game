import 'dart:ui' as ui;

import 'package:bonfire/bonfire.dart';
import 'package:flame/flame.dart';

class KaelaSpriteSheet {
  static const String _path = 'Kaela/';

  static const int frameCount = 5;
  static const double frameSize = 64.0;

  static const int canvasSize = 128;

  static const double visualSize = 32.0;

  static const double componentSize = visualSize * canvasSize / frameSize;

  static const double idleScale = 1.0;
  static const double walkScale = 1.15;
  static const double attackScale = 1.65;
  static const double defendScale = 1.50;
  static const double jumpScale = 1.65;

  static const double idleStepTime = 0.20;
  static const double walkStepTime = 0.12;
  static const double attackStepTime = 0.10;
  static const double jumpStepTime = 0.125;
  static const double defendStepTime = 0.15;

  static const double jumpDuration = frameCount * jumpStepTime;

  static const double attackDuration = frameCount * attackStepTime;

  static const double defendDuration = frameCount * defendStepTime;

  static final Map<String, Future<ui.Image>> _cache = {};

  static Future<ui.Image> _normalize(String file, double scale) async {
    final image = await Flame.images.load('$_path$file');

    final double frameWidth = image.width / frameCount;

    final double frameHeight = image.height.toDouble();

    final recorder = ui.PictureRecorder();

    final canvas = ui.Canvas(recorder);

    final paint = ui.Paint()
      ..filterQuality = ui.FilterQuality.none
      ..isAntiAlias = false;

    const double baseline = 112.0;

    for (int i = 0; i < frameCount; i++) {
      final source = ui.Rect.fromLTWH(
        i * frameWidth,
        0,
        frameWidth,
        frameHeight,
      );

      final double width = frameWidth * scale;
      final double height = frameHeight * scale;

      final double x = i * canvasSize + (canvasSize - width) / 2;

      final double y = baseline - height;

      final destination = ui.Rect.fromLTWH(x, y, width, height);

      canvas.save();

      canvas.clipRect(
        ui.Rect.fromLTWH(
          i * canvasSize.toDouble(),
          0,
          canvasSize.toDouble(),
          canvasSize.toDouble(),
        ),
      );

      canvas.drawImageRect(image, source, destination, paint);

      canvas.restore();
    }

    final picture = recorder.endRecording();

    final result = await picture.toImage(canvasSize * frameCount, canvasSize);

    picture.dispose();

    print('Sprite carregada: $file');
    print('Original: ${image.width} x ${image.height}');
    print('Escala aplicada: $scale');
    print('Frame normalizado: $canvasSize x $canvasSize');

    return result;
  }

  static Future<SpriteAnimation> _load(
    String file, {
    required double scale,
    required double stepTime,
    bool loop = true,
  }) async {
    final key = '$file-$scale';

    try {
      final image = await _cache.putIfAbsent(
        key,
        () => _normalize(file, scale),
      );

      return SpriteAnimation.fromFrameData(
        image,
        SpriteAnimationData.sequenced(
          amount: frameCount,
          stepTime: stepTime,
          textureSize: Vector2(canvasSize.toDouble(), canvasSize.toDouble()),
          texturePosition: Vector2.zero(),
          loop: loop,
        ),
      );
    } catch (e) {
      _cache.remove(key);

      print('Erro ao carregar $file: $e');

      rethrow;
    }
  }

  static Future<SpriteAnimation> get idleRight => _load(
    'Kaela_idle.png',
    scale: idleScale,
    stepTime: idleStepTime,
    loop: true,
  );

  static Future<SpriteAnimation> get runRight => _load(
    'Kaela_andando.png',
    scale: walkScale,
    stepTime: walkStepTime,
    loop: true,
  );

  static Future<SpriteAnimation> get attackRight => _load(
    'Kaela_atacando.png',
    scale: attackScale,
    stepTime: attackStepTime,
    loop: false,
  );

  static Future<SpriteAnimation> get jump => _load(
    'Kaela_pulando.png',
    scale: jumpScale,
    stepTime: jumpStepTime,
    loop: false,
  );

  static Future<SpriteAnimation> get defendRight => _load(
    'Kaela_defendendo.png',
    scale: defendScale,
    stepTime: defendStepTime,
    loop: false,
  );

  static Future<void> preload() async {
    await Future.wait([idleRight, runRight, attackRight, jump, defendRight]);

    print('Todas as animações da Kaela carregadas!');
  }
}
