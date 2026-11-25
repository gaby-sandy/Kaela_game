import 'package:bonfire/bonfire.dart';
import 'kaela_spritesheet.dart';

class Kaela extends SimplePlayer with WithCollision {
  double nivelPetrificacao = 0.0;

  Kaela({required Vector2 position})
      : super(
          position: position,
          size: Vector2(32, 48),
          speed: 120,
          life: 100,
          animation: SimpleDirectionAnimation(
            idleRight: KaelaSpriteSheet.idleRight,
            runRight: KaelaSpriteSheet.runRight,
          ),
        );

  @override
  Future<void> onLoad() async {
    // Adiciona hitbox diretamente; o tamanho pode ser menor que o sprite
    add(RectangleHitbox(
      size: Vector2(20, 24),
      position: Vector2(6, 22), // offset relativo ao canto superior esquerdo do sprite
    ));
    return super.onLoad();
  }

  void testemunhar(double peso) {
    nivelPetrificacao = (nivelPetrificacao + peso).clamp(0.0, 1.0);
  }
}