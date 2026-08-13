import '../../../../core/services/ble/i_ble_service.dart';
import '../../domain/entities/health_data.dart';
import '../../domain/repositories/i_health_repository.dart';

/// Implementação concreta do repositório de saúde na camada de Data.
/// Atua como o maestro, consumindo dados do serviço BLE e repassando para o aplicativo.
class HealthRepositoryImpl implements IHealthRepository {
  final IBleService _bleService;

  HealthRepositoryImpl(this._bleService);

  @override
  Stream<HealthData> get healthDataStream => _bleService.healthDataStream;

  @override
  Stream<bool> get connectionStatusStream => _bleService.connectionStatusStream;

  @override
  Future<void> startMonitoring() async {
    await _bleService.connect();
  }

  @override
  Future<void> stopMonitoring() async {
    await _bleService.disconnect();
  }
}