import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../app/injection/service_locator.dart';
import '../bloc/health_bloc.dart';
import '../bloc/health_event.dart';
import '../bloc/health_state.dart';
import '../widgets/health_metric_card.dart';
import '../widgets/heart_rate_chart_card.dart'; // <-- 1. IMPORTANTE: Import do gráfico
import '../widgets/heart_rate_indicator.dart';

class HealthDashboardPage extends StatelessWidget {
  const HealthDashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<HealthBloc>()..add(StartMonitoringEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Utoch Monitor',
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1.0),
          ),
          centerTitle: true,
          elevation: 0,
          backgroundColor: Colors.transparent,
          actions: [
            BlocBuilder<HealthBloc, HealthState>(
              builder: (context, state) {
                bool isConnected = state is HealthMonitoringState && state.isConnected;
                return Padding(
                  padding: const EdgeInsets.only(right: 16.0),
                  child: Chip(
                    avatar: Icon(
                      isConnected ? Icons.bluetooth_connected : Icons.bluetooth_disabled,
                      color: isConnected ? Colors.blueAccent : Colors.grey,
                      size: 18,
                    ),
                    label: Text(isConnected ? 'Conectado' : 'Offline'),
                    backgroundColor: isConnected
                        ? Colors.blue.withOpacity(0.2)
                        : Colors.grey.withOpacity(0.2),
                  ),
                );
              },
            )
          ],
        ),
        body: BlocBuilder<HealthBloc, HealthState>(
          builder: (context, state) {
            if (state is HealthLoadingState || state is HealthInitialState) {
              return const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CircularProgressIndicator(color: Colors.blueAccent),
                    SizedBox(height: 20),
                    Text(
                      'Buscando e conectando ao Utoch Monitor...',
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  ],
                ),
              );
            }

            if (state is HealthErrorState) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(Icons.error_outline, color: Colors.redAccent, size: 64),
                      const SizedBox(height: 16),
                      Text(
                        state.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 16, color: Colors.white70),
                      ),
                      const SizedBox(height: 24),
                      ElevatedButton.icon(
                        onPressed: () {
                          context.read<HealthBloc>().add(StartMonitoringEvent());
                        },
                        icon: const Icon(Icons.refresh),
                        label: const Text('Tentar Novamente'),
                      )
                    ],
                  ),
                ),
              );
            }

            if (state is HealthMonitoringState) {
              final data = state.data;
              return RefreshIndicator(
                onRefresh: () async {
                  context.read<HealthBloc>().add(StartMonitoringEvent());
                },
                child: Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 800),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          // 1. Destaque de Frequência Cardíaca
                          HeartRateIndicator(bpm: data.heartRate),
                          const SizedBox(height: 16),

                          // ===================================================
                          // 2. AQUI ENTRA O NOVO GRÁFICO HISTÓRICO!
                          // ===================================================
                          HeartRateChartCard(history: data.heartRateHistory),
                          const SizedBox(height: 16),

                          // 3. Grid de métricas menores (SpO2 e Temp)
                          GridView.count(
                            crossAxisCount: 2,
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            crossAxisSpacing: 16,
                            mainAxisSpacing: 16,
                            childAspectRatio: 2.2,
                            children: [
                              HealthMetricCard(
                                title: 'OXIMETRIA (SpO2)',
                                value: '${data.spO2}',
                                unit: '%',
                                icon: Icons.water_drop,
                                iconColor: Colors.lightBlueAccent,
                              ),
                              HealthMetricCard(
                                title: 'TEMPERATURA',
                                value: '${data.temperature}',
                                unit: '°C',
                                icon: Icons.thermostat,
                                iconColor: Colors.orangeAccent,
                              ),
                            ],
                          ),
                          const SizedBox(height: 16),

                          // 4. Card da Bateria
                          Card(
                            elevation: 4,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            color: Theme.of(context)
                                .colorScheme
                                .surfaceVariant
                                .withOpacity(0.6),
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20.0, vertical: 16.0),
                              child: Row(
                                mainAxisAlignment:
                                MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      Icon(
                                        data.batteryLevel > 20
                                            ? Icons.battery_charging_full
                                            : Icons.battery_alert,
                                        color: data.batteryLevel > 20
                                            ? Colors.greenAccent
                                            : Colors.redAccent,
                                        size: 32,
                                      ),
                                      const SizedBox(width: 12),
                                      const Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            'Bateria do Utoch Monitor',
                                            style: TextStyle(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16),
                                          ),
                                          Text(
                                            'Autonomia restante estimada',
                                            style: TextStyle(
                                                color: Colors.grey,
                                                fontSize: 12),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                  Text(
                                    '${data.batteryLevel}%',
                                    style: const TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.white,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(height: 24),

                          // 5. Rodapé
                          Center(
                            child: Text(
                              'Última leitura sincronizada: ${data.timestamp.hour.toString().padLeft(2, '0')}:${data.timestamp.minute.toString().padLeft(2, '0')}:${data.timestamp.second.toString().padLeft(2, '0')}',
                              style: const TextStyle(
                                  color: Colors.grey, fontSize: 12),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            }

            return const SizedBox.shrink();
          },
        ),
      ),
    );
  }
}