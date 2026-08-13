import '../entities/health_data.dart';

/// Contrato na camada de Domínio para o repositório de dados de saúde.
/// Define as operações que as telas e BLoCs podem solicitar sem conhecer a infraestrutura.
abstract class IHealthRepository {
  /// Fluxo de dados de saúde em tempo real (FC, SpO2, Temp, Bateria)
  Stream<HealthData> get healthDataStream;

  /// Fluxo com o status atual da conexão com o anel (True = Conectado)
  Stream<bool> get connectionStatusStream;

  /// Inicia o monitoramento conectando-se ao Smart Ring
  Future<void> startMonitoring();

  /// Interrompe o monitoramento e desconecta do Smart Ring
  Future<void> stopMonitoring();
}