import 'package:dart_server/core/logger/app_logger.dart';
import 'package:mongo_dart/mongo_dart.dart';

import '../config/env.dart';

class Database {
  final Db _db;
  Database._(this._db);
  static Database? _instance;

  static Future<Database> connect(Env env) async {
    if (_instance != null) _instance;
    AppLogger.info('[db] Connecting..');
    final db = await Db.create(env.mongoUri);
    await db.open();
    _instance = Database._(db);
    AppLogger.info('[db] connected');
    return _instance!;
  }

  static Database get instance {
    if (_instance == null) {
      throw Exception('DataBase not connected!');
    }
    return _instance!;
  }

  DbCollection collection(String name) => _db.collection(name);

  bool get isDbConnected => _db.isConnected;
}
