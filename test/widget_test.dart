import 'package:flutter_test/flutter_test.dart';
import 'package:new_game/game_state.dart';

void main() {
  test('o estado global pode ser atualizado', () {
    final state = GameState.instance;

    state.vida = state.vidaMaxima;
    state.receberDano(10);

    expect(state.vida, 90);
  });
}
