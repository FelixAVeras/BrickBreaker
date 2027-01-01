import 'package:brick_breaker/widgets/game_app.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Permite portrait y landscape en tabletas/plegables sin cortar el viewport
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]);

  // Modo edge-to-edge limpio; SafeArea en GameApp protege barras y gestos
  await SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);

  runApp(const GameApp());
}