import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

/// Card que renderiza o gráfico de linha do histórico de batimentos cardíacos.
class HeartRateChartCard extends StatelessWidget {
  final List<int> history;

  const HeartRateChartCard({super.key, required this.history});

  @override
  Widget build(BuildContext context) {
    if (history.isEmpty) return const SizedBox.shrink();

    // Converte a lista de inteiros para pontos FlSpot (Eixo X = Índice, Eixo Y = BPM)
    final List<FlSpot> spots = history.asMap().entries.map((entry) {
      return FlSpot(entry.key.toDouble(), entry.value.toDouble());
    }).toList();

    // Define os limites superior e inferior dinâmicos com margem
    final double minY = (history.reduce((a, b) => a < b ? a : b) - 5).toDouble().clamp(40.0, 200.0);
    final double maxY = (history.reduce((a, b) => a > b ? a : b) + 5).toDouble().clamp(40.0, 200.0);

    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      color: Theme.of(context).colorScheme.surfaceVariant.withOpacity(0.6),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'HISTÓRICO RECENTE',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 1.2,
                    color: Colors.grey,
                  ),
                ),
                Icon(Icons.show_chart, color: Colors.redAccent, size: 20),
              ],
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 140,
              child: LineChart(
                LineChartData(
                  gridData: const FlGridData(show: false),
                  titlesData: const FlTitlesData(
                    leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    bottomTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  borderData: FlBorderData(show: false),
                  minX: 0,
                  maxX: (spots.length - 1).toDouble(),
                  minY: minY,
                  maxY: maxY,
                  lineBarsData: [
                    LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      curveSmoothness: 0.35,
                      color: Colors.redAccent,
                      barWidth: 3,
                      isStrokeCapRound: true,
                      dotData: FlDotData(
                        show: true,
                        getDotPainter: (spot, percent, barData, index) {
                          // Destaque para o ponto mais recente
                          if (index == spots.length - 1) {
                            return FlDotCirclePainter(
                              radius: 5,
                              color: Colors.redAccent,
                              strokeWidth: 2,
                              strokeColor: Colors.white,
                            );
                          }
                          return FlDotCirclePainter(
                            radius: 2,
                            color: Colors.redAccent.withOpacity(0.4),
                            strokeWidth: 0,
                          );
                        },
                      ),
                      // Preenchimento sombreado sob a linha
                      belowBarData: BarAreaData(
                        show: true,
                        gradient: LinearGradient(
                          colors: [
                            Colors.redAccent.withOpacity(0.35),
                            Colors.redAccent.withOpacity(0.0),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}