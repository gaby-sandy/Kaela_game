import 'dart:math' as math;

import 'package:bonfire/bonfire.dart';

import 'kaela_spritesheet.dart';

class Kaela extends SimplePlayer with WithCollision {
  double nivelPetrificacao = 0.0;

  // --- Pulo ---
  bool _pulando = false;
  double _tempoPulo = 0.0;
  static const double _duracaoPulo = 0.4;
  static const double _alturaPulo = 28.0;

  // --- Ataque (intervalo manual, exigido no 4.x) ---
  final _attackTick = IntervalTick(400);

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
      );

  @override
  Future<void> onLoad() async {
    add(RectangleHitbox(size: Vector2(20, 24), position: Vector2(6, 22)));
    return super.onLoad();
  }

  @override
  void onJoystickAction(JoystickActionEvent event) {
    if (event.event == ActionEvent.DOWN) {
      if (event.id == 1) {
        pular(); // Botão 1 = Pulo
      } else if (event.id == 2) {
        _tentarAtacar(); // Botão 2 = Ataque
      }
    }
    super.onJoystickAction(event);
  }

  void _tentarAtacar() {
    if (!_attackTick.update(0)) return;

    // 1. Executa primeiro a lógica de dano do ataque
    attack.melee(
      damage: 15,
      size: Vector2(32, 32),
      withPush: true,
      // O animation aqui é o efeito de ataque, pode manter ou remover
    );

    // 2. Força o corpo do personagem a tocar a animação de ataque
    animation?.playOnce(
      KaelaSpriteSheet.attackRight,
      useCompFlip: true, // Mantém a lógica de espelhamento esquerda/direita
      onFinish: () {
        // Após o término, restaura para a animação idle (o SimplePlayer normalmente gerencia automaticamente, mas a chamada explícita é mais segura)
        animation?.play(SimpleAnimationEnum.idleRight);
      },
    );
  }

  // --- Pulo ---
  void pular() {
    if (_pulando) return;
    _pulando = true;
    _tempoPulo = 0.0;

    animation?.playOnce(
      KaelaSpriteSheet.jump, // Future aceito pelo playOnce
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

    // Atualiza o cooldown do ataque com o tempo real do frame
    _attackTick.update(dt);

    // Lógica do pulo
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
