import 'package:bonfire/bonfire.dart';
import 'package:flutter/material.dart';
import 'player/kaela.dart';

void main() {
  runApp(const KaelaRPG());
}

class KaelaRPG extends StatelessWidget {
  const KaelaRPG({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Kaela RPG',
      home: Scaffold(
        body: BonfireWidget(
         map: WorldMapByTiled(
  WorldMapReader.fromAsset('maps/aldravia.json'),
  forceTileSize: Vector2(32, 32),
),
          player: Kaela(position: Vector2(100, 100)),
          playerControllers: [
  Joystick(
    directional: JoystickDirectional(),
    actions: [
      JoystickAction(
        actionId: 1,
        margin: const EdgeInsets.only(bottom: 80, right: 80),
        size: 60,
        color: Colors.blue.withOpacity(0.5),
      ),
    ],
  ),
],
          cameraConfig: CameraConfig(
            zoom: 1.5,
            moveOnlyMapArea: true,
          ),
        ),
      ),
    );
  }
}