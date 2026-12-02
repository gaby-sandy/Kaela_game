import 'package:bonfire/bonfire.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:new_game/player/kaela.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Kaela', () {
    test('deve iniciar com vida, defesa e tamanho definidos', () {
      final kaela = Kaela(position: Vector2(100, 100));

      expect(kaela.life.value, 100);
      expect(kaela.defesa, 0.3);
      expect(kaela.nivelPetrificacao, 0);
      expect(kaela.speed, 120);
    });

    test('testemunhar deve acumular e limitar a petrificacao', () {
      final kaela = Kaela(position: Vector2(100, 100));

      kaela.testemunhar(0.4);
      expect(kaela.nivelPetrificacao, 0.4);

      kaela.testemunhar(0.9);
      expect(kaela.nivelPetrificacao, 1);

      kaela.testemunhar(-2);
      expect(kaela.nivelPetrificacao, 0);
    });
  });
}
