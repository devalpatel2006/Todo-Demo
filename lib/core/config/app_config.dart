import 'flavor.dart';

class AppConfig {
  final Flavor flavor;
  final String appName;
  final String baseUrl;

  static late AppConfig instance;

  AppConfig({
    required this.flavor,
    required this.appName,
    required this.baseUrl,
  }) {
    instance = this;
  }
}
