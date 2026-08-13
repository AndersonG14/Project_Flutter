import '../../domain/entities/health_data.dart';

class HealthDataModel extends HealthData {
  const HealthDataModel({
    required super.heartRate,
    required super.spO2,
    required super.temperature,
    required super.batteryLevel,
    required super.timestamp,
    required super.heartRateHistory, // <-- Adicionado para repassar ao HealthData
  });

  factory HealthDataModel.fromJson(Map<String, dynamic> json) {
    return HealthDataModel(
      heartRate: json['heartRate'] as int,
      spO2: json['spO2'] as int,
      temperature: (json['temperature'] as num).toDouble(),
      batteryLevel: json['batteryLevel'] as int,
      timestamp: DateTime.parse(json['timestamp'] as String),
      heartRateHistory: (json['heartRateHistory'] as List<dynamic>?)
          ?.map((e) => e as int)
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'heartRate': heartRate,
      'spO2': spO2,
      'temperature': temperature,
      'batteryLevel': batteryLevel,
      'timestamp': timestamp.toIso8601String(),
      'heartRateHistory': heartRateHistory,
    };
  }
}