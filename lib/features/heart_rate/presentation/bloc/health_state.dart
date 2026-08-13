import 'package:equatable/equatable.dart';
import '../../domain/entities/health_data.dart';

/// Classe base para todos os estados que a nossa tela pode assumir.
abstract class HealthState extends Equatable {
  const HealthState();

  @override
  List<Object?> get props => [];
}

/// 1. Estado inicial: O app acabou de abrir e ainda não começou a buscar o anel.
class HealthInitialState extends HealthState {}

/// 2. Estado de carregamento: O Bluetooth está buscando e conectando ao Smart Ring.
class HealthLoadingState extends HealthState {}

/// 3. Estado de Sucesso/Monitoramento: O anel conectou e está enviando dados em tempo real!
class HealthMonitoringState extends HealthState {
  final HealthData data;
  final bool isConnected;

  const HealthMonitoringState({
    required this.data,
    required this.isConnected,
  });

  @override
  List<Object?> get props => [data, isConnected];
}

/// 4. Estado de Erro: Algo deu errado (ex: Bluetooth desligado, anel longe, falha no sensor).
class HealthErrorState extends HealthState {
  final String message;

  const HealthErrorState(this.message);

  @override
  List<Object?> get props => [message];
}