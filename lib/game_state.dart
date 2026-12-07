import 'package:flutter/foundation.dart';

class GameState extends ChangeNotifier {
  GameState._();
  static final GameState instance = GameState._();

  double _petrificacao = 0.0;
  double _vida = 100;
  final double vidaMaxima = 100;

  int sementesRestantes = 7;
  bool trevoIntacto = true;

  double get petrificacao => _petrificacao;
  set petrificacao(double valor) {
    _petrificacao = valor.clamp(0.0, 1.0);
    notifyListeners();
  }

  double get vida => _vida;
  set vida(double valor) {
    _vida = valor.clamp(0.0, vidaMaxima);
    notifyListeners();
  }

  int get sementes => sementesRestantes;
  set sementes(int valor) {
    sementesRestantes = valor.clamp(0, 7);
    notifyListeners();
  }

  void testemunhar(double peso) {
    _petrificacao = (_petrificacao + peso).clamp(0.0, 1.0);
    notifyListeners();
  }

  void receberDano(double dano) {
    _vida = (_vida - dano).clamp(0.0, vidaMaxima);
    notifyListeners();
  }

  void plantarSemente() {
    plantar();
  }

  void plantar() {
    if (sementesRestantes > 0) {
      sementesRestantes--;
      notifyListeners();
    }
  }
}
