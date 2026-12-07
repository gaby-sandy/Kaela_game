import 'package:material_ui/material_ui.dart' hide GlobalMaterialLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:bonfire/bonfire.dart';
import 'package:new_game/darius/darius.dart';

import 'player/kaela.dart';
import 'enemies/goblin.dart';
import 'player/kaela_hud.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();

void main() {
  runApp(const KaelaRPG());
}

class KaelaRPG extends StatelessWidget {
  const KaelaRPG({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      title: 'Kaela RPG',
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ],
      supportedLocales: const [Locale('pt', 'BR'), Locale('en', 'US')],
      home: Scaffold(
        body: BonfireWidget(
          map: WorldMapByTiled(
            WorldMapReader.fromAsset('maps/aldravia.json'),
            forceTileSize: Vector2(32, 32),
          ),
          player: Kaela(position: Vector2(100, 100)),
          components: [
            Goblin(position: Vector2(200, 200)),
            Goblin(position: Vector2(300, 300)),
            Darius(position: Vector2(400, 400)),
          ],
          playerControllers: [
            Joystick(
              directional: JoystickDirectional(),
              actions: [
                JoystickAction(
                  actionId: 1,
                  margin: const EdgeInsets.only(bottom: 60, right: 60),
                  size: 60,
                  color: Colors.blue.withValues(alpha: 0.5),
                ),
                JoystickAction(
                  actionId: 2,
                  margin: const EdgeInsets.only(bottom: 140, right: 60),
                  size: 60,
                  color: Colors.red.withValues(alpha: 0.5),
                ),
              ],
            ),
          ],
          cameraConfig: CameraConfig(zoom: 1.5, moveOnlyMapArea: true),
          overlayBuilderMap: {'hud': (context, game) => const KaelaHUD()},
          initialActiveOverlays: const ['hud'],
        ),
      ),
    );
  }
}
