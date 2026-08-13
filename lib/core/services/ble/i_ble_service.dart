import 'dart:async';
import '../../../features/heart_rate/domain/entities/health_data.dart';

/// Contrato abstrato (Interface) para o serviço de Bluetooth Low Energy (BLE).
/// Garante a Inversão de Dependência do SOLID: a interface gráfica só conhecerá isso.
abstract class IBleService {
  /// Retorna um Stream (fluxo reativo contínuo) dos dados de saúde emitidos em tempo real.
  Stream<HealthData> get healthDataStream;

  /// Retorna o status de conexão atual (conectado ou desconectado).
  Stream<bool> get connectionStatusStream;

  /// Inicia a varredura e conexão com o Smart Ring.
  Future<void> connect();

  /// Encerra a conexão com o Smart Ring.
  Future<void> disconnect();
}
