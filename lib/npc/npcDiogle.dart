import 'package:bonfire/bonfire.dart';

import '../player/kaela.dart';

abstract class NpcDialogavel extends SimpleNpc with WithCollision, WithSensor {
  bool _jaFalou = false;
  bool _dialogoAberto = false;

  bool get dialogoUnico => false;

  NpcDialogavel({
    required super.position,
    required super.size,
    required Future<SpriteAnimation> idleRight,
    required Future<SpriteAnimation> runRight,
  }) : super(
         speed: 0,
         animation: SimpleDirectionAnimation(
           idleRight: idleRight,
           runRight: runRight,
         ),
       );

  @override
  Future<void> onLoad() async {
    add(RectangleHitbox(size: Vector2(20, 24), position: Vector2(6, 22)));

    sensor.onContactListener((component) {
      if (component is! Kaela) return;
      _tentarAbrirDialogo(component);
    });

    sensor.onContactEndListener((component) {
      if (component is Kaela && !dialogoUnico) {}
    });

    return super.onLoad();
  }

  void _tentarAbrirDialogo(Kaela kaela) {
    if (_dialogoAberto) return;
    if (dialogoUnico && _jaFalou) return;

    _dialogoAberto = true;
    _jaFalou = true;

    TalkDialog.show(
      gameRef.context,
      falas,
      onFinish: () {
        _dialogoAberto = false;
        aoTerminar(kaela);
      },
      onClose: () {
        _dialogoAberto = false;
      },
    );
  }

  List<Say> get falas;

  void aoTerminar(Kaela kaela) {}
}
