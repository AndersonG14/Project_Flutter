import 'dart:async';
import 'dart:math';
import '../models/health_data_model.dart';

abstract class HealthRemoteDataSource {
  Stream<HealthDataModel> getHealthDataStream();
}

class HealthRemoteDataSourceImpl implements HealthRemoteDataSource {
  final Random _random = Random();

  // Lista que acumula o histórico na memória (mantém as últimas 12 leituras)
  final List<int> _history = [72, 70, 73, 75, 74, 78, 76, 75];

  @override
  Stream<HealthDataModel> getHealthDataStream() async* {
    while (true) {
      await Future.delayed(const Duration(seconds: 2));

      // Simula uma pequena variação realista
      final int bpm = 65 + _random.nextInt(25); // BPM entre 65 e 90
      final int spO2 = 95 + _random.nextInt(5); // SpO2 entre 95% e 99%
      final double temp = double.parse((36.2 + _random.nextDouble() * 0.8).toStringAsFixed(1));

      // Atualiza o histórico
      _history.add(bpm);
      if (_history.length > 12) {
        _history.removeAt(0); // Mantém no máximo 12 pontos
      }

      yield HealthDataModel(
        heartRate: bpm,
        spO2: spO2,
        temperature: temp,
        batteryLevel: 95,
        timestamp: DateTime.now(),
        heartRateHistory: List<int>.from(_history),
      );
    }
  }
}