import 'dart:math' as math;

import 'package:bonfire/bonfire.dart';
import 'package:new_game/game_state.dart';

import 'kaela_spritesheet.dart';

enum KaelaState { idle, walking, attacking, jumping, defending }

class Kaela extends SimplePlayer with WithCollision {
  double nivelPetrificacao = 0.0;

  double defesa = 0.3;

  KaelaState estado = KaelaState.idle;

  bool _pulando = false;
  bool _atacando = false;
  bool _defendendo = false;

  bool _olhandoEsquerda = false;

  double _tempoPulo = 0.0;
  double _cooldownAtaque = 0.0;

  static const double _tamanho = KaelaSpriteSheet.componentSize;

  static const double _duracaoPulo = KaelaSpriteSheet.jumpDuration;

  static const double _alturaPulo = 10.0;

  static const double _danoAtaque = 15.0;

  static const double _intervaloAtaque = 0.15;

  bool get defendendo => _defendendo;

  bool get atacando => _atacando;

  bool get pulando => _pulando;

  bool get executandoAcao => _pulando || _atacando || _defendendo;

  Kaela({required super.position})
    : super(
        size: Vector2(_tamanho, _tamanho),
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
    await KaelaSpriteSheet.preload();

    await super.onLoad();

    add(RectangleHitbox(size: Vector2(18, 14), position: Vector2(23, 41)));

    estado = KaelaState.idle;

    print('Kaela carregada com sucesso!');
    print('Posição: $position');
    print('Tamanho: $size');
  }

  @override
  void onJoystickAction(JoystickActionEvent event) {
    if (event.event == ActionEvent.DOWN) {
      if (event.id == 1) {
        pular();
      } else if (event.id == 2) {
        _tentarAtacar();
      } else if (event.id == 3) {
        defender();
      }
    }

    super.onJoystickAction(event);
  }

  void _tentarAtacar() {
    if (executandoAcao ||
        _cooldownAtaque > 0 ||
        life.isDead ||
        animation == null) {
      return;
    }

    stop();

    _atacando = true;

    estado = KaelaState.attacking;

    _cooldownAtaque = KaelaSpriteSheet.attackDuration + _intervaloAtaque;

    attack.melee(damage: _danoAtaque, size: Vector2(32, 32), withPush: true);

    animation?.playOnce(
      KaelaSpriteSheet.attackRight,

      useCompFlip: true,

      runToTheEnd: true,

      onFinish: () {
        _atacando = false;

        _retornarIdle();
      },
    );
  }

  void pular() {
    if (executandoAcao || life.isDead || animation == null) {
      return;
    }

    _pulando = true;

    _tempoPulo = 0.0;

    estado = KaelaState.jumping;

    animation?.playOnce(
      KaelaSpriteSheet.jump,

      useCompFlip: true,

      runToTheEnd: true,

      onFinish: () {
        _pulando = false;

        _tempoPulo = 0.0;

        _retornarIdle();
      },
    );
  }

  void defender() {
    if (executandoAcao || life.isDead || animation == null) {
      return;
    }

    stop();

    _defendendo = true;

    estado = KaelaState.defending;

    animation?.playOnce(
      KaelaSpriteSheet.defendRight,

      useCompFlip: true,

      runToTheEnd: true,

      onFinish: () {
        _defendendo = false;

        _retornarIdle();
      },
    );
  }

  void _retornarIdle() {
    if (life.isDead) return;

    estado = KaelaState.idle;

    animation?.play(
      _olhandoEsquerda
          ? SimpleAnimationEnum.idleLeft
          : SimpleAnimationEnum.idleRight,
    );
  }

  @override
  void update(double dt) {
    final posicaoAnterior = position.clone();

    if (_atacando || _defendendo) {
      stop();
    }

    super.update(dt);

    if (life.isDead) {
      stop();
      return;
    }

    if (_cooldownAtaque > 0) {
      _cooldownAtaque = math.max(0.0, _cooldownAtaque - dt);
    }

    if (_pulando) {
      _tempoPulo = math.min(_tempoPulo + dt, _duracaoPulo);
    }

    final deslocamento = position - posicaoAnterior;

    if (!executandoAcao) {
      if (deslocamento.x < -0.01) {
        _olhandoEsquerda = true;
      } else if (deslocamento.x > 0.01) {
        _olhandoEsquerda = false;
      }

      if (deslocamento.length > 0.01) {
        estado = KaelaState.walking;
      } else {
        estado = KaelaState.idle;
      }
    }
  }

  @override
  void render(Canvas canvas) {
    if (!_pulando) {
      super.render(canvas);
      return;
    }

    final t = (_tempoPulo / _duracaoPulo).clamp(0.0, 1.0).toDouble();

    final offsetY = -_alturaPulo * math.sin(math.pi * t);

    canvas.save();

    canvas.translate(0, offsetY);

    super.render(canvas);

    canvas.restore();
  }

  void testemunhar(double peso) {
    nivelPetrificacao = (nivelPetrificacao + peso).clamp(0.0, 1.0).toDouble();
  }
}
