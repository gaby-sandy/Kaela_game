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
          playerControllers: [ Joystick(
            directional: JoystickDirectional(),
          )],
          cameraConfig: CameraConfig(
            zoom: 1.5,
            moveOnlyMapArea: true,
          ),
        ),
      ),
    );
  }
}