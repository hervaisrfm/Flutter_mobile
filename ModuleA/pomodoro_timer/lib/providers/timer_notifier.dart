import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_vibrate/flutter_vibrate.dart';
import '../models/timer_state.dart';

final timerProvider = StateNotifierProvider<TimerNotifier, TimerState>((ref) {
  return TimerNotifier();
});

class TimerNotifier extends StateNotifier<TimerState> {
  Timer? _timer;

  TimerNotifier() : super(TimerState.initial());

  void demarrer() {
    _timer?.cancel();
    state = state.copyWith(status: TimerStatus.enCours);
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.secondesRestantes > 0) {
        state = state.copyWith(
          secondesRestantes: state.secondesRestantes - 1,
        );
      } else {
        _passerAuCycleSuivant();
      }
    });
  }

  void mettreEnPause() {
    _timer?.cancel();
    _timer = null;
    state = state.copyWith(status: TimerStatus.enPause);
  }

  void reprendre() {
    if (state.status == TimerStatus.enPause) {
      demarrer();
    }
  }

  void reinitialiser() {
    _timer?.cancel();
    _timer = null;
    state = TimerState.initial();
  }

  void _passerAuCycleSuivant() {
    _timer?.cancel();
    _timer = null;
    
    // _vibrer();
    
    if (!state.estPause) {
      final nouveauxCycles = state.cyclesCompletes + 1;
      state = TimerState(
        secondesRestantes: 5 * 60,
        status: TimerStatus.termine,
        cyclesCompletes: nouveauxCycles,
        estPause: true,
      );
    } else {
      state = TimerState(
        secondesRestantes: 25 * 60,
        status: TimerStatus.termine,
        cyclesCompletes: state.cyclesCompletes,
        estPause: false,
      );
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}