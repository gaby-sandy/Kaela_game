import 'package:material_ui/material_ui.dart';
import 'package:new_game/game_state.dart';

class KaelaHUD extends StatelessWidget {
  const KaelaHUD({super.key});

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Align(
            alignment: Alignment.topLeft,
            child: AnimatedBuilder(
              animation: GameState.instance,
              builder: (context, _) {
                final vida = GameState.instance.vida;
                final maxima = GameState.instance.vidaMaxima;
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Kaela',
                      style: TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    const SizedBox(height: 4),
                    Container(
                      width: 160,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Colors.black54,
                        borderRadius: BorderRadius.circular(7),
                        border: Border.all(color: Colors.white30),
                      ),
                      child: FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: (vida / maxima).clamp(0.0, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            color: Color.lerp(
                              Colors.red,
                              Colors.green,
                              vida / maxima,
                            ),
                            borderRadius: BorderRadius.circular(7),
                          ),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
