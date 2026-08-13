/// Classe abstrata base para tratamento de falhas no domínio da Clean Architecture.
abstract class Failure {
  final String message;
  const Failure(this.message);
}

/// Falha genérica de comunicação Bluetooth
class BleFailure extends Failure {
  const BleFailure([super.message = 'Falha de comunicação com o dispositivo Bluetooth.']);
}

/// Falha de armazenamento local
class CacheFailure extends Failure {
  const CacheFailure([super.message = 'Falha ao acessar os dados armazenados no dispositivo.']);
}

/// Falha de validação ou de lógica de negócios de saúde
class HealthDataFailure extends Failure {
  const HealthDataFailure([super.message = 'Dados de saúde inválidos ou fora da margem esperada.']);
}