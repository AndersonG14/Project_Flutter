import 'package:flutter/material.dart';

/// Widget que exibe o Batimento Cardíaco principal e possui uma animação
/// que faz o ícone de coração pulsar na tela.
class HeartRateIndicator extends StatefulWidget {
  final int bpm;

  const HeartRateIndicator({super.key, required this.bpm});

  @override
  State<HeartRateIndicator> createState() => _HeartRateIndicatorState();
}

class _HeartRateIndicatorState extends State<HeartRateIndicator>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    // Configura o motor da animação
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    );

    // Faz o ícone aumentar até 30% do tamanho e depois voltar
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.3).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );

    _updatePulseSpeed();
  }

  @override
  void didUpdateWidget(HeartRateIndicator oldWidget) {
    super.didUpdateWidget(oldWidget);
    // Se o valor de BPM mudou (ex: de 72 para 75), atualizamos a velocidade da batida
    if (oldWidget.bpm != widget.bpm) {
      _updatePulseSpeed();
    }
  }

  void _updatePulseSpeed() {
    if (widget.bpm > 0) {
      // Calcula quanto tempo (em milissegundos) dura 1 batimento com base no BPM
      final int durationMs = (60000 / widget.bpm).round();
      _controller.duration = Duration(milliseconds: durationMs ~/ 2);
      // Inicia o batimento contínuo (ida e volta)
      _controller.repeat(reverse: true);
    } else {
      _controller.stop();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 8,
      shadowColor: Colors.redAccent.withOpacity(0.3),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      color: Theme.of(context).colorScheme.surfaceVariant,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Text(
              'FREQUÊNCIA CARDÍACA',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5,
                color: Colors.grey,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                ScaleTransition(
                  scale: _scaleAnimation,
                  child: const Icon(
                    Icons.favorite,
                    color: Colors.redAccent,
                    size: 48,
                  ),
                ),
                const SizedBox(width: 16),
                Text(
                  '${widget.bpm}',
                  style: const TextStyle(
                    fontSize: 72,
                    fontWeight: FontWeight.w900,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'BPM',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.2),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                '● Zona de Repouso Normal',
                style: TextStyle(color: Colors.greenAccent, fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }
}