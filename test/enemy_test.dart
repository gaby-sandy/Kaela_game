import 'package:bonfire/bonfire.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:new_game/enemies/goblin.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Goblin', () {
    test('deve iniciar com vida, velocidade e tamanho definidos', () {
      final goblin = Goblin(position: Vector2(200, 200));

      expect(goblin.life.value, 30);
      expect(goblin.speed, 60);
      expect(goblin.size.x, 32);
      expect(goblin.size.y, 32);
    });
  });
}
