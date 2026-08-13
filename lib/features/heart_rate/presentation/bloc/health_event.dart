import 'package:equatable/equatable.dart';

/// Classe base para todos os eventos que o BLoC de Saúde pode receber.
abstract class HealthEvent extends Equatable {
  const HealthEvent();

  @override
  List<Object?> get props => [];
}

/// Evento disparado (ex: ao abrir a tela) para iniciar a conexão com o anel e escutar os dados.
class StartMonitoringEvent extends HealthEvent {}

/// Evento disparado (ex: botão de parar ou fechar o app) para pausar e desconectar do anel.
class StopMonitoringEvent extends HealthEvent {}