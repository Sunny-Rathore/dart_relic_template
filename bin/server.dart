import 'package:dart_server/app.dart';
import 'package:dart_server/config/app_config.dart';
import 'package:dart_server/config/env.dart';

void main() async {
  final env = Env.load();
  AppConfig.initialize(env);
  await createApp(env);
}
