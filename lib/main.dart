import 'package:flutter/material.dart';
import 'app/injection/service_locator.dart';
import 'features/heart_rate/presentation/pages/health_dashboard_page.dart'; // <-- Importação da tela

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Utoch Monitor',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0D47A1),
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const HealthDashboardPage(), // <-- AQUI COLOCAMOS NOSSA PÁGINA FINAL!
    );
  }
}