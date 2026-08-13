enum Environment { mock, ble }

/// Gerencia a configuração global do ambiente de execução.
class EnvConfig {
  /// Define o ambiente atual (Padrão inicial: Mock para simulação)
  static Environment environment = Environment.mock;

  static bool get isMock => environment == Environment.mock;
  static bool get isBle => environment == Environment.ble;

}