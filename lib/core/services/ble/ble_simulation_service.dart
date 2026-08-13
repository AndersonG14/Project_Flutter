import 'dart:async';
import 'dart:math';
import '../../../../features/heart_rate/domain/entities/health_data.dart';
import 'i_ble_service.dart';

class BleSimulationService implements IBleService {
  final _healthDataController = StreamController<HealthData>.broadcast();
  final _connectionStatusController = StreamController<bool>.broadcast();
  Timer? _timer;
  final Random _random = Random();

  // Lista na memória para guardar os últimos batimentos
  final List<int> _history = [72, 70, 73, 75, 74, 78, 76, 75];

  @override
  Stream<HealthData> get healthDataStream => _healthDataController.stream;

  @override
  Stream<bool> get connectionStatusStream => _connectionStatusController.stream;

  @override
  Future<void> connect() async {
    _connectionStatusController.add(true);
    _timer?.cancel();

    _timer = Timer.periodic(const Duration(seconds: 2), (_) {
      final int bpm = 65 + _random.nextInt(25);

      // Adiciona o novo batimento e mantém no máximo 12 pontos
      _history.add(bpm);
      if (_history.length > 12) {
        _history.removeAt(0);
      }

      final healthData = HealthData(
        heartRate: bpm,
        spO2: 95 + _random.nextInt(5),
        temperature: double.parse((36.2 + _random.nextDouble() * 0.8).toStringAsFixed(1)),
        batteryLevel: 95,
        timestamp: DateTime.now(),
        heartRateHistory: List<int>.from(_history), // <-- Repassa a lista atualizada
      );

      _healthDataController.add(healthData);
    });
  }

  @override
  Future<void> disconnect() async {
    _timer?.cancel();
    _connectionStatusController.add(false);
  }
}