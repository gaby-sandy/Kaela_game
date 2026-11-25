import 'package:flutter/foundation.dart';

class GameState extends ChangeNotifier {
  static final GameState instance = GameState._();
  GameState._();

  double petrificacao = 0.0;
  int sementes = 7;
  bool trevoIntacto = true;

  void testemunhar(double peso) {
    petrificacao = (petrificacao + peso).clamp(0.0, 1.0);
    notifyListeners(); // ≈ setState global — quem escuta, redesenha
  }

  void plantarSemente() {
    if (sementes > 0) {
      sementes--;
      notifyListeners();
    }
  }
}