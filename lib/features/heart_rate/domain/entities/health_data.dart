import 'package:equatable/equatable.dart';

class HealthData extends Equatable {
  final int heartRate;
  final int spO2;
  final double temperature;
  final int batteryLevel;
  final DateTime timestamp;
  final List<int> heartRateHistory;

  const HealthData({
    required this.heartRate,
    required this.spO2,
    required this.temperature,
    required this.batteryLevel,
    required this.timestamp,
    this.heartRateHistory = const [],
  });

  @override
  List<Object?> get props => [
    heartRate,
    spO2,
    temperature,
    batteryLevel,
    timestamp,
    heartRateHistory,
  ];
}