enum TimerStatus { repos, enCours, enPause, termine }

class TimerState {
  final int secondesRestantes;
  final TimerStatus status;
  final int cyclesCompletes;
  final bool estPause; // true = pause (5 min), false = travail (25 min)

  const TimerState({
    required this.secondesRestantes,
    required this.status,
    required this.cyclesCompletes,
    required this.estPause,
  });

  // État initial
  factory TimerState.initial() {
    return const TimerState(
      secondesRestantes: 25 * 60, // 25 minutes
      status: TimerStatus.repos,
      cyclesCompletes: 0,
      estPause: false,
    );
  }

  // Durée totale actuelle (travail ou pause)
  int get dureeTotale => estPause ? 5 * 60 : 25 * 60;
  
  // Progression (0.0 à 1.0)
  double get progression => 1 - (secondesRestantes / dureeTotale);
  
  // Format MM:SS
  String get tempsFormate {
    final minutes = secondesRestantes ~/ 60;
    final secondes = secondesRestantes % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secondes.toString().padLeft(2, '0')}';
  }

  TimerState copyWith({
    int? secondesRestantes,
    TimerStatus? status,
    int? cyclesCompletes,
    bool? estPause,
  }) {
    return TimerState(
      secondesRestantes: secondesRestantes ?? this.secondesRestantes,
      status: status ?? this.status,
      cyclesCompletes: cyclesCompletes ?? this.cyclesCompletes,
      estPause: estPause ?? this.estPause,
    );
  }

  @override
  String toString() {
    return 'TimerState(secondesRestantes: $secondesRestantes, status: $status, cyclesCompletes: $cyclesCompletes, estPause: $estPause)';
  }
}