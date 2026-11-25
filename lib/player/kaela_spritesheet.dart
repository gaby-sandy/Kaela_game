
import 'package:bonfire/bonfire.dart';

class KaelaSpriteSheet {
  static Future<SpriteAnimation> get idleRight => SpriteAnimation.load(
        'player/kaela_idle.png',   
        SpriteAnimationData.sequenced(
          amount: 4,               // 4 quadros na imagem
          stepTime: 0.2,           // 0.2s por quadro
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
}