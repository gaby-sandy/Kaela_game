import 'dart:async' as async;

import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';

import 'package:new_game/game_state.dart';

import '../enemies/goblin.dart';
import 'darius_spritesheet.dart';

enum DariusState { idle, walking, attacking, jumping, defending }

class Darius extends SimpleEnemy with WithSensor {
  double nivelPetrificacao = 0.0;
  double defesa = 0.3;

  DariusState estado = DariusState.idle;

  bool _dialogoAberto = false;
  bool _dialogoEmCooldown = false;
  bool _animacaoEspecial = false;
  bool _viradoParaEsquerda = false;

  async.Timer? _timerDialogo;

  final _meleeTick = IntervalTick(800, tickFirstUpdate: true);

  static const double raioVisao = 150;
  static const double alcanceAtaque = 36;
  static const double danoAtaque = 15;

  late final SimpleDirectionAnimation _animacoes;

  Darius({required Vector2 position})
    : this._(
        position: position,
        animacoes: SimpleDirectionAnimation(
          idleRight: DariusSpriteSheet.idleRight,
          runRight: DariusSpriteSheet.runRight,
          enabledFlipX: true,
        ),
      );

  Darius._({
    required Vector2 position,
    required SimpleDirectionAnimation animacoes,
  }) : _animacoes = animacoes,
       super(
         position: position,
         size: Vector2(
           DariusSpriteSheet.componentSize,
           DariusSpriteSheet.componentSize,
         ),
         speed: 120,
         life: 100,
         animation: animacoes,
       ) {
    life.onRemoveLifeListener((amount) {
      GameState.instance.receberDano(amount);
    });

    life.receivesAttackFrom = AcceptableAttackOriginEnum.ENEMY;
  }

  @override
  Future<void> onLoad() async {
    await DariusSpriteSheet.preload();

    await super.onLoad();

    add(RectangleHitbox(size: Vector2(18, 14), position: Vector2(23, 41)));

    sensor.onContactListener((component) {
      if (component is Player &&
          !_dialogoAberto &&
          !_dialogoEmCooldown &&
          !_animacaoEspecial) {
        _abrirDialogo();
      }
    });
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (life.isDead) {
      stop();
      return;
    }

    if (_animacaoEspecial) {
      return;
    }

    if (_dialogoAberto) {
      _ficarIdle();
      return;
    }

    if (gameRef.player == null || gameRef.player!.life.isDead) {
      _ficarIdle();
      return;
    }

    vision.seeEnemy(
      radiusVision: raioVisao,

      notObserved: () {
        _ficarIdle();
      },

      observed: (enemies) {
        final alvosVivos = enemies
            .whereType<Goblin>()
            .where((e) => !e.life.isDead)
            .toList();

        if (alvosVivos.isEmpty) {
          _ficarIdle();
          return;
        }

        alvosVivos.sort(
          (a, b) => position
              .distanceTo(a.position)
              .compareTo(position.distanceTo(b.position)),
        );

        final target = alvosVivos.first;

        final distancia = position.distanceTo(target.position);

        if (target.position.x != position.x) {
          _viradoParaEsquerda = target.position.x < position.x;
        }

        if (distancia <= alcanceAtaque) {
          stop();

          if (_meleeTick.update(dt)) {
            _atacar();
          } else {
            _ficarIdle();
          }
        } else {
          estado = DariusState.walking;

          moveToPosition(target.position);
        }
      },
    );
  }

  void _ficarIdle() {
    if (_animacaoEspecial) return;

    stop();

    estado = DariusState.idle;
  }

  void _atacar() {
    if (_animacaoEspecial || life.isDead) {
      return;
    }

    stop();

    _executarAnimacao(DariusSpriteSheet.attackRight, DariusState.attacking);

    attack.melee(damage: danoAtaque, size: Vector2(32, 32), withPush: true);
  }

  void defender() {
    if (_animacaoEspecial || life.isDead) {
      return;
    }

    _executarAnimacao(DariusSpriteSheet.defendRight, DariusState.defending);
  }

  void pular() {
    if (_animacaoEspecial || life.isDead) {
      return;
    }

    _executarAnimacao(DariusSpriteSheet.jump, DariusState.jumping);
  }

  Future<void> _executarAnimacao(
    Future<SpriteAnimation> sprite,
    DariusState novoEstado,
  ) async {
    if (_animacaoEspecial) return;

    stop();

    _animacaoEspecial = true;
    estado = novoEstado;

    try {
      await _animacoes.playOnce(
        sprite,
        runToTheEnd: true,
        flipX: _viradoParaEsquerda,
        onFinish: () {
          _animacaoEspecial = false;
          _ficarIdle();
        },
      );
    } catch (_) {
      _animacaoEspecial = false;
      _ficarIdle();
      rethrow;
    }
  }

  void _abrirDialogo() {
    if (_dialogoAberto ||
        _dialogoEmCooldown ||
        _animacaoEspecial ||
        life.isDead) {
      return;
    }

    _dialogoAberto = true;

    _ficarIdle();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!isMounted || life.isDead) {
        _finalizarDialogo();
        return;
      }

      final ctx = gameRef.context;

      if (!ctx.mounted) {
        _finalizarDialogo();
        return;
      }

      try {
        TalkDialog.show(
          ctx,
          [
            Say(
              personSayDirection: PersonSayDirection.LEFT,
              person: _retratoDarius(),
              header: _cabecalhoDarius(),
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
              margin: const EdgeInsets.only(left: 4),
              boxDecoration: _decoracaoDialogo(),
              bottom: _indicadorContinuar(),
              text: const [TextSpan(text: 'Você não parece um goblin...')],
            ),
            Say(
              personSayDirection: PersonSayDirection.LEFT,
              person: _retratoDarius(),
              header: _cabecalhoDarius(),
              padding: const EdgeInsets.fromLTRB(18, 14, 18, 14),
              margin: const EdgeInsets.only(left: 4),
              boxDecoration: _decoracaoDialogo(),
              bottom: _indicadorContinuar(),
              text: const [
                TextSpan(
                  text: 'Eu sou Darius. Se vir um goblin, me avise. Eu cuido dele.',
                ),
              ],
            ),
          ],
          onFinish: _finalizarDialogo,
          onClose: _finalizarDialogo,
          backgroundColor: const Color(0x99000000),
          boxTextHeight: 116,
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 34),
          talkAlignment: Alignment.bottomCenter,
          style: const TextStyle(
            color: Color(0xFFF4E7C5),
            fontSize: 17,
            height: 1.35,
            letterSpacing: 0.25,
          ),
          speed: 28,
        );
      } catch (error, stackTrace) {
        debugPrint('Erro no diálogo do Darius: $error');
        debugPrintStack(stackTrace: stackTrace);

        _finalizarDialogo();
      }
    });
  }

  void _finalizarDialogo() {
    _dialogoAberto = false;

    _timerDialogo?.cancel();

    _dialogoEmCooldown = true;

    _timerDialogo = async.Timer(const Duration(seconds: 5), () {
      _dialogoEmCooldown = false;
    });
  }

  void testemunhar(double peso) {
    nivelPetrificacao = (nivelPetrificacao + peso).clamp(0.0, 1.0).toDouble();
  }

  @override
  void onRemove() {
    _timerDialogo?.cancel();
    super.onRemove();
  }

  Widget _retratoDarius() {
    return Container(
      width: 92,
      height: 92,
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: const Color(0xFF17130D),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFC5A66A), width: 2),
        boxShadow: const [
          BoxShadow(
            color: Color(0x88000000),
            blurRadius: 8,
            offset: Offset(3, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(4),
        child: Image.asset(
          'assets/images/Darius/Darius_idle.png',
          fit: BoxFit.cover,
          filterQuality: FilterQuality.none,
        ),
      ),
    );
  }

  Widget _cabecalhoDarius() {
    return Align(
      alignment: Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.only(left: 106, bottom: 6),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
        decoration: BoxDecoration(
          color: const Color(0xFF8A5A2A),
          borderRadius: BorderRadius.circular(4),
          border: Border.all(color: const Color(0xFFE0C187)),
        ),
        child: const Text(
          'DARIUS',
          style: TextStyle(
            color: Color(0xFFFFF2CC),
            fontSize: 13,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }

  BoxDecoration _decoracaoDialogo() {
    return BoxDecoration(
      gradient: const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [Color(0xF028251F), Color(0xF0100F0D)],
      ),
      borderRadius: BorderRadius.circular(6),
      border: Border.all(color: const Color(0xFFC5A66A), width: 2),
      boxShadow: const [
        BoxShadow(
          color: Color(0xA0000000),
          blurRadius: 12,
          offset: Offset(4, 6),
        ),
      ],
    );
  }

  Widget _indicadorContinuar() {
    return const Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: EdgeInsets.only(right: 4, top: 4),
        child: Text(
          'TOQUE PARA CONTINUAR  ›',
          style: TextStyle(
            color: Color(0xFFC5A66A),
            fontSize: 11,
            fontWeight: FontWeight.bold,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }
}
