import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';

import 'goblin_spritesheet.dart';
import '../player/kaela.dart';

enum EstadoGoblin { patrulhando, perseguindo, atacando }

class Goblin extends SimpleEnemy with WithCollision, WithLifeBar {
  EstadoGoblin _estado = EstadoGoblin.patrulhando;
  final _ataqueTick = IntervalTick(800, tickFirstUpdate: true);
  bool _tocandoAnimacaoAtaque = false;

  Goblin({required super.position})
    : super(
        size: Vector2(32, 32),
        speed: 60,
        life: 30,
        animation: SimpleDirectionAnimation(
          idleRight: GoblinSpriteSheet.idleRight,
          runRight: GoblinSpriteSheet.runRight,
        ),
      ) {
    lifeBar.setup(borderRadius: BorderRadius.circular(2), borderWidth: 2);
    life.receivesAttackFrom = AcceptableAttackOriginEnum.PLAYER_AND_ALLY;
  }

  @override
  Future<void> onLoad() async {
    await super.onLoad();
    collision.bodyType = BodyType.dynamic;
  }

  double get _distanciaKaela => gameRef.player != null
      ? position.distanceTo(gameRef.player!.position)
      : double.infinity;

  @override
  void update(double dt) {
    super.update(dt);
    if (life.isDead || gameRef.player == null) return;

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
        moveToPosition(gameRef.player!.position);
      case EstadoGoblin.atacando:
        stop();
        if (_ataqueTick.update(dt)) {
          _atacarKaela();
        }
      case EstadoGoblin.patrulhando:
        stop();
    }
  }

  void _atacarKaela() {
    final player = gameRef.player;
    if (player == null || player is! Kaela) return;
    if (position.distanceTo(player.position) > 36) return;

    const danoBruto = 10.0;
    final danoFinal = danoBruto * (1.0 - player.defesa);
    player.life.remove(danoFinal);

    if (!_tocandoAnimacaoAtaque) {
      _tocandoAnimacaoAtaque = true;
      animation?.playOnce(
        GoblinSpriteSheet.attackRight,
        useCompFlip: true,
        runToTheEnd: true,
        onFinish: () {
          _tocandoAnimacaoAtaque = false;
        },
      );
    }
  }
}
