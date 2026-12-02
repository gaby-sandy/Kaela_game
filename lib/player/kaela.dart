import 'dart:math' as math;

import 'package:bonfire/bonfire.dart';

import 'kaela_spritesheet.dart';

import 'package:new_game/game_state.dart';

class Kaela extends SimplePlayer with WithCollision {
  double nivelPetrificacao = 0.0;

  double defesa = 0.3;

  bool _pulando = false;
  double _tempoPulo = 0.0;
  static const double _duracaoPulo = 0.4;
  static const double _alturaPulo = 28.0;
  double _cooldownAtaque = 0;

  Kaela({required super.position})
    : super(
        size: Vector2(32, 48),
        speed: 120,
        life: 100,
        animation: SimpleDirectionAnimation(
          idleRight: KaelaSpriteSheet.idleRight,
          runRight: KaelaSpriteSheet.runRight,
          enabledFlipX: true,
        ),
      ) {
    life.onRemoveLifeListener((amount) {
      GameState.instance.receberDano(amount);
    });

    life.receivesAttackFrom = AcceptableAttackOriginEnum.ENEMY;
  }

  @override
  Future<void> onLoad() async {
    add(RectangleHitbox(size: Vector2(20, 24), position: Vector2(6, 22)));
    return super.onLoad();
  }

  @override
  void onJoystickAction(JoystickActionEvent event) {
    if (event.event == ActionEvent.DOWN) {
      if (event.id == 1) {
        pular();
      } else if (event.id == 2) {
        _tentarAtacar();
      }
    }
    super.onJoystickAction(event);
  }

  void _tentarAtacar() {
    if (_cooldownAtaque > 0 || life.isDead) return;

    _cooldownAtaque = 0.4;

    attack.melee(damage: 15, size: Vector2(32, 32), withPush: true);

    animation?.playOnce(
      KaelaSpriteSheet.attackRight,
      useCompFlip: true,
      onFinish: () {
        animation?.play(SimpleAnimationEnum.idleRight);
      },
    );
  }

  void pular() {
    if (_pulando || life.isDead) return;
    _pulando = true;
    _tempoPulo = 0.0;

    animation?.playOnce(
      KaelaSpriteSheet.jump,
      useCompFlip: true,
      onFinish: () {
        _pulando = false;
        _tempoPulo = 0.0;
      },
    );
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (_cooldownAtaque > 0) {
      _cooldownAtaque -= dt;
    }

    if (!_pulando) return;
    _tempoPulo += dt;
    if (_tempoPulo >= _duracaoPulo) {
      _pulando = false;
      _tempoPulo = 0.0;
    }
  }

  @override
  void render(Canvas canvas) {
    if (_pulando) {
      final t = _tempoPulo / _duracaoPulo;
      final offsetY = -_alturaPulo * math.sin(math.pi * t);
      canvas.save();
      canvas.translate(0, offsetY);
      super.render(canvas);
      canvas.restore();
    } else {
      super.render(canvas);
    }
  }

  void testemunhar(double peso) {
    nivelPetrificacao = (nivelPetrificacao + peso).clamp(0.0, 1.0);
  }
}
