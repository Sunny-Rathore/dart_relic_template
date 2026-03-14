import 'package:dotenv/dotenv.dart';

class Env {
  final String host;
  final int port;
  final String mongoUri;
  final String mongoDatabaseName;
  final String jwtSecret;
  final int jwtExpiryHours;
  final List<String> allowedOrigins;
  final String appEnv;

  const Env({
    required this.host,
    required this.port,
    required this.mongoUri,
    required this.mongoDatabaseName,
    required this.jwtSecret,
    required this.jwtExpiryHours,
    required this.allowedOrigins,
    required this.appEnv,
  });

  static Env load() {
    final env = DotEnv(includePlatformEnvironment: true)..load();
    return Env(
      host: env['HOST'] ?? '0.0.0.0',
      port: int.tryParse(env['PORT'] ?? '8080') ?? 8080,
      mongoUri: env['MONGO_URI'] ?? '',
      mongoDatabaseName: env['MONGO_DB_NAME'] ?? 'my_relic_db',
      jwtSecret: env['JWT_SECRET'] ?? 'change_this_secret_in_production',
      jwtExpiryHours: int.tryParse(env['JWT_EXPIRY_HOURS'] ?? '24') ?? 24,
      allowedOrigins: (env['ALLOWED_ORIGINS'] ?? '*').split(','),
      appEnv: env['APP_ENV'] ?? 'development',
    );
  }

  bool get isProduction => appEnv == 'production';
  bool get isDevelopment => appEnv == 'development';
}
