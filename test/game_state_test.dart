import 'package:flutter_test/flutter_test.dart';
import 'package:new_game/game_state.dart';

void main() {
  group('GameState', () {
    final state = GameState.instance;

    setUp(() {
      state.vida = 100;
      state.petrificacao = 0;
      state.sementes = 7;
      state.trevoIntacto = true;
    });

    test('deve iniciar com os valores padrão do estado', () {
      expect(state.vida, 100);
      expect(state.vidaMaxima, 100);
      expect(state.petrificacao, 0);
      expect(state.sementes, 7);
      expect(state.trevoIntacto, isTrue);
    });

    test('receberDano reduz a vida', () {
      var notificacoes = 0;
      state.addListener(() => notificacoes++);

      state.receberDano(30);

      expect(state.vida, 70);
      expect(notificacoes, 1);
    });

    test('receberDano não permite vida negativa', () {
      state.receberDano(150);

      expect(state.vida, 0);
    });

    test('receberDano não permite vida acima do máximo', () {
      state.receberDano(-20);

      expect(state.vida, 100);
    });

    test('testemunhar limita a petrificacao entre 0 e 1', () {
      state.testemunhar(0.7);
      expect(state.petrificacao, 0.7);

      state.testemunhar(0.8);
      expect(state.petrificacao, 1);

      state.testemunhar(-3);
      expect(state.petrificacao, 0);
    });

    test('plantarSemente decrementa enquanto houver sementes', () {
      state.plantarSemente();
      state.plantarSemente();

      expect(state.sementes, 5);

      state.sementes = 0;
      state.plantarSemente();

      expect(state.sementes, 0);
    });
  });
}
