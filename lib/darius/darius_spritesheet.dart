import 'package:bonfire/bonfire.dart';

class DariusSpriteSheet {
  static const String _path = 'Darius/';
  static const double frameSize = 64;
  static const int frameCount = 5;

  static Future<SpriteAnimation> _load(
    String file, {
    required double stepTime,
    bool loop = true,
  }) {
    return SpriteAnimation.load(
      '$_path$file',
      SpriteAnimationData.sequenced(
        amount: frameCount,
        stepTime: stepTime,
        textureSize: Vector2(frameSize, frameSize),
        loop: loop,
      ),
    );
  }

  static Future<SpriteAnimation> get idleRight =>
      _load('Darius_idle.png', stepTime: 0.25);

  static Future<SpriteAnimation> get runRight =>
      _load('Darius_andando.png', stepTime: 0.125);

  static Future<SpriteAnimation> get attackRight =>
      _load('Darius_atacando.png', stepTime: 0.08, loop: false);

  static Future<SpriteAnimation> get jump =>
      _load('Darius_pulando.png', stepTime: 0.125, loop: false);

  static Future<SpriteAnimation> get defendRight =>
      _load('Darius_defendendo.png', stepTime: 0.15, loop: false);
}
