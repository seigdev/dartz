import 'package:flutter_dotenv/flutter_dotenv.dart';

enum Environment { dev, live }

class EnvironmentPath {
  static late Environment env;

  static void set({required Environment environment}) {
    env = environment;
  }

  static Future<void> load() async {
    if (env == Environment.live) {
      await dotenv.load(fileName: ".env");
      return;
    }
    await dotenv.load(fileName: ".env");
  }

  static String get baseUrl => env == Environment.live ? _liveUrl : _devUrl;

  static final String _liveUrl = dotenv.get("BASE_URL");
  static final String _devUrl = dotenv.get("BASE_URL");
}
