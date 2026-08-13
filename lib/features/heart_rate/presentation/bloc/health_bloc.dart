import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/repositories/i_health_repository.dart';
import 'health_event.dart';
import 'health_state.dart';

/// O BLoC responsável pela lógica de apresentação dos dados de saúde.
class HealthBloc extends Bloc<HealthEvent, HealthState> {
  final IHealthRepository _repository;

  // Injetamos o repositório via construtor e iniciamos com o estado Initial
  HealthBloc(this._repository) : super(HealthInitialState()) {
    // Mapeamento: Quando chegar um StartMonitoringEvent, execute a função _onStartMonitoring
    on<StartMonitoringEvent>(_onStartMonitoring);

    // Mapeamento: Quando chegar um StopMonitoringEvent, execute a função _onStopMonitoring
    on<StopMonitoringEvent>(_onStopMonitoring);
  }

  Future<void> _onStartMonitoring(
      StartMonitoringEvent event,
      Emitter<HealthState> emit,
      ) async {
    // 1. Avisa a tela para mostrar um "girando / carregando"
    emit(HealthLoadingState());

    try {
      // 2. Manda o repositório iniciar a conexão com o anel
      await _repository.startMonitoring();

      // 3. emit.forEach é um recurso poderoso do BLoC:
      // Ele fica "escutando" o Stream em tempo real. Cada vez que o anel enviar uma
      // nova medição (a cada 2 segundos no nosso simulador), ele emite automaticamente
      // um novo HealthMonitoringState para a tela se atualizar!
      await emit.forEach(
        _repository.healthDataStream,
        onData: (data) => HealthMonitoringState(
          data: data,
          isConnected: true,
        ),
        onError: (error, stackTrace) => HealthErrorState(
          'Erro na leitura dos sensores biológicos: $error',
        ),
      );
    } catch (e) {
      emit(HealthErrorState('Falha ao conectar no Smart Ring: $e'));
    }
  }

  Future<void> _onStopMonitoring(
      StopMonitoringEvent event,
      Emitter<HealthState> emit,
      ) async {
    await _repository.stopMonitoring();
    emit(HealthInitialState());
  }

  @override
  Future<void> close() {
    // Garante que, se o app for fechado ou a tela destruída, desconectamos o sensor para poupar bateria
    _repository.stopMonitoring();
    return super.close();
  }
}