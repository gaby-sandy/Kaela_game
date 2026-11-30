import 'package:bonfire/bonfire.dart';

class KaelaSpriteSheet {
  static Future<SpriteAnimation> get idleRight => SpriteAnimation.load(
    'player/kaela_idle.png',
    SpriteAnimationData.sequenced(
      amount: 4, // 4 quadros na imagem
      stepTime: 0.2, // 0.2s por quadro
      textureSize: Vector2(32, 48), // tamanho de CADA quadro
    ),
  );

  static Future<SpriteAnimation> get runRight => SpriteAnimation.load(
    'player/kaela_run.png',
    SpriteAnimationData.sequenced(
      amount: 6,
      stepTime: 0.1,
      textureSize: Vector2(32, 48),
    ),
  );
  static Future<SpriteAnimation> get jump => SpriteAnimation.load(
    'player/kaela_jump.png',
    SpriteAnimationData.sequenced(
      amount: 4,
      stepTime: 0.1,
      textureSize: Vector2(32, 48),
      loop: false,
    ),
  );
  static Future<SpriteAnimation> get attackRight => SpriteAnimation.load(
    'player/kaela_attack.png',
    SpriteAnimationData.sequenced(
      amount: 5,
      stepTime: 0.15,
      textureSize: Vector2(32, 48),
      loop: false,
    ),
  );
}
