import 'app.dart';
import 'core/config/app_config.dart';
import 'core/config/flavor.dart';
import 'core/crash/crash_handler.dart';

void main() {
  AppConfig(
    flavor: Flavor.dev,
    appName: 'Todo Dev',
    baseUrl: 'https://dummyjson.com',
  );

  CrashHandler.run(() => const MyApp());
}
