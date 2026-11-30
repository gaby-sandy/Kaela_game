import 'package:bonfire/bonfire.dart';

import 'goblin_spritesheet.dart';

enum EstadoGoblin { patrulhando, perseguindo, atacando }

class Goblin extends SimpleEnemy with WithCollision {
  EstadoGoblin _estado = EstadoGoblin.patrulhando;
  final _ataqueTick = IntervalTick(800, tickFirstUpdate: true); // 0.8s em ms

  Goblin({required Vector2 position})
    : super(
        position: position,
        size: Vector2(32, 32),
        speed: 60,
        life: 30,
        animation: SimpleDirectionAnimation(
          idleRight: GoblinSpriteSheet.idleRight,
          runRight: GoblinSpriteSheet.runRight,
        ),
      );

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    // Configuração de colisão no Bonfire 4.0 (via objeto collision)
    collision.bodyType = BodyType.dynamic;
    // Nota: para hitbox customizada, adicione um RectangleHitbox no onLoad
  }

  double get _distanciaKaela => gameRef.player != null
      ? position.distanceTo(gameRef.player!.position)
      : double.infinity;

  @override
  void update(double dt) {
    super.update(dt);
    if (isDead || gameRef.player == null) return;

    final distancia = _distanciaKaela;
    if (distancia <= 28) {
      _estado = EstadoGoblin.atacando;
    } else if (distancia <= 150) {
      _estado = EstadoGoblin.perseguindo;
    } else {
      _estado = EstadoGoblin.patrulhando;
    }

    switch (_estado) {
      case EstadoGoblin.perseguindo:
        // No Bonfire 4.0, use moveToPosition via pathFinding ou movimento direto
        // Se não tiver pathFinding, pode usar moveToPosition do próprio componente (verifique a API)
        moveToPosition(gameRef.player!.position);
      case EstadoGoblin.atacando:
        stop(); // Substitui stopMove()
        if (_ataqueTick.update(dt)) {
          attack.melee(
            damage: 10,
            size: Vector2(24, 24),
          ); // Novo método de ataque
        }
      case EstadoGoblin.patrulhando:
        stop();
    }
  }
}
