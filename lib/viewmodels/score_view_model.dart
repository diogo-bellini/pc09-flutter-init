class ScoreViewModel{
  int pontosTime1 = 0;
  int pontosTime2 = 0;

  int? ultimoTime;
  int? ultimoValor;

  void adicionarPontos(int time, int pontos){
    if(time == 1){
      pontosTime1 += pontos;
      ultimoTime = time;
      ultimoValor = pontos;
      return;
    }
    if(time == 2){
      pontosTime2 += pontos;
      ultimoTime = time;
      ultimoValor = pontos;
      return;
    }
  }

  bool podeVoltarLance() {
    return ultimoTime != null && ultimoValor != null;
  }

  void voltarLance() {
    if (!podeVoltarLance()) {
      return;
    }

    if (ultimoTime == 1) {
      pontosTime1 -= ultimoValor!;
    } else {
      pontosTime2 -= ultimoValor!;
    }

    ultimoTime = null;
    ultimoValor = null;
  }
}