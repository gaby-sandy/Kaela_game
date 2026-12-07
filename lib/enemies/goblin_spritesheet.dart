import 'package:bonfire/bonfire.dart';

class GoblinSpriteSheet {
  static final Vector2 _quadro = Vector2(32, 32);

  static Future<SpriteAnimation> get idleRight => SpriteAnimation.load(
    'enemies/goblin_idle.png',
    SpriteAnimationData.sequenced(
      amount: 2,
      stepTime: 0.4,
      textureSize: _quadro,
    ),
  );

  static Future<SpriteAnimation> get runRight => SpriteAnimation.load(
    'enemies/goblin_run.png',
    SpriteAnimationData.sequenced(
      amount: 4,
      stepTime: 0.15,
      textureSize: _quadro,
    ),
  );

  static Future<SpriteAnimation> get attackRight => SpriteAnimation.load(
    'enemies/goblin_attack.png',
    SpriteAnimationData.sequenced(
      amount: 3,
      stepTime: 0.2,
      textureSize: _quadro,
      loop: false,
    ),
  );

  static Future<SpriteAnimation> get dieRight => SpriteAnimation.load(
    'enemies/goblin_death.png',
    SpriteAnimationData.sequenced(
      amount: 5,
      stepTime: 0.12,
      textureSize: _quadro,
      loop: false,
    ),
  );
}
