import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../providers/timer_notifier.dart';
import '../models/timer_state.dart';
import '../widgets/circular_progress.dart';

class PomodoroPage extends ConsumerWidget {
  const PomodoroPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);
    final notifier = ref.read(timerProvider.notifier);
    
    // Changer la couleur selon le mode
    final backgroundColor = timerState.estPause ? Colors.green[700] : Colors.red[700];
    final cardColor = timerState.estPause ? Colors.green[400] : Colors.red[400];
    const textColor = Colors.white;
    
    return Scaffold(
      backgroundColor: backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // En-tête avec cycles
            _buildHeader(timerState, cardColor!, textColor),
            
            const Spacer(),
            
            // Affichage principal du timer
            _buildTimerDisplay(timerState, notifier, cardColor, textColor),
            
            const Spacer(),
            
            // Boutons de contrôle
            _buildControls(timerState, notifier),
            
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(TimerState state, Color cardColor, Color textColor) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(30),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Icon(
                state.estPause ? Icons.free_breakfast : Icons.work,
                color: textColor,
                size: 24,
              ),
              const SizedBox(width: 10),
              Text(
                state.estPause ? 'PAUSE' : 'TRAVAIL',
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              'Cycle ${state.cyclesCompletes}',
              style: TextStyle(
                color: textColor,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimerDisplay(
    TimerState state,
    TimerNotifier notifier,
    Color cardColor,
    Color textColor,
  ) {
    return Column(
      children: [
        CircularProgressIndicatorCustom(
          progression: state.progression,
          size: 250,
          strokeWidth: 15,
          color: Colors.white,
          backgroundColor: Colors.white30,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                state.tempsFormate,
                style: TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  fontFamily: 'monospace',
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white24,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _getStatusText(state.status),
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  String _getStatusText(TimerStatus status) {
    switch (status) {
      case TimerStatus.repos:
        return 'Prêt';
      case TimerStatus.enCours:
        return 'En cours';
      case TimerStatus.enPause:
        return 'En pause';
      case TimerStatus.termine:
        return 'Terminé';
    }
  }

  Widget _buildControls(TimerState state, TimerNotifier notifier) {
    final isRunning = state.status == TimerStatus.enCours;
    final isPaused = state.status == TimerStatus.enPause;
    final isIdle = state.status == TimerStatus.repos || state.status == TimerStatus.termine;
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(40),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // Bouton Réinitialiser
          _ControlButton(
            icon: Icons.refresh,
            label: 'Reset',
            onPressed: () => notifier.reinitialiser(),
            color: Colors.grey,
          ),
          
          if (!isRunning && !isPaused && isIdle)
            _ControlButton(
              icon: Icons.play_arrow,
              label: 'Démarrer',
              onPressed: () => notifier.demarrer(),
              color: Colors.green,
            ),
          
          if (isRunning)
            _ControlButton(
              icon: Icons.pause,
              label: 'Pause',
              onPressed: () => notifier.mettreEnPause(),
              color: Colors.orange,
            ),
          
          if (isPaused)
            _ControlButton(
              icon: Icons.play_arrow,
              label: 'Reprendre',
              onPressed: () => notifier.reprendre(),
              color: Colors.green,
            ),
        ],
      ),
    );
  }
}

class _ControlButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onPressed;
  final Color color;

  const _ControlButton({
    required this.icon,
    required this.label,
    required this.onPressed,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(30),
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Colors.white, size: 32),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }
}