import 'package:get_it/get_it.dart';
import '../../core/services/ble/ble_simulation_service.dart';
import '../../core/services/ble/i_ble_service.dart';
import '../../features/heart_rate/data/repositories/health_repository_impl.dart';
import '../../features/heart_rate/domain/repositories/i_health_repository.dart';
import '../../features/heart_rate/presentation/bloc/health_bloc.dart'; // <-- NOVA IMPORTAÇÃO
import '../config/env_config.dart';

final GetIt getIt = GetIt.instance;

Future<void> setupServiceLocator() async {
  // 1. Serviços de Infraestrutura
  if (EnvConfig.isMock) {
    getIt.registerLazySingleton<IBleService>(() => BleSimulationService());
  } else {
    getIt.registerLazySingleton<IBleService>(() => BleSimulationService());
  }

  // 2. Repositórios
  getIt.registerLazySingleton<IHealthRepository>(
        () => HealthRepositoryImpl(getIt<IBleService>()),
  );

  // 3. BLoCs (Apresentação)
  // Usamos registerFactory para que uma nova instância do BLoC seja criada sempre
  // que uma nova tela precisar dele, gerenciando a memória perfeitamente.
  getIt.registerFactory<HealthBloc>(
        () => HealthBloc(getIt<IHealthRepository>()),
  );
}