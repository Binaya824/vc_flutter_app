import '../data/config_loader.dart';

class ConfigService {
  final ConfigLoader loader = ConfigLoader();

  Future<Map<String, dynamic>> getHomeConfig() async {
    final fullConfig = await loader.loadConfig();

    if (!fullConfig["config"].containsKey("home")) {
      throw Exception("Config missing 'home' key");
    }

    return fullConfig["config"]["home"];
  }

  Future<Map<String, dynamic>> getNavConfig() async {
    final fullConfig = await loader.loadConfig();

    if (!fullConfig["config"].containsKey("navigation")) {
      throw Exception("Config missing 'navigation' key");
    }

    return fullConfig["config"]["navigation"];
  }
}
