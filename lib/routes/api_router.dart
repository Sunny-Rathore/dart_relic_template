import 'package:dart_server/handlers/auth_handler.dart';
import 'package:dart_server/routes/address_route.dart';
import 'package:dart_server/routes/category_route.dart';
import 'package:dart_server/routes/room_route.dart';
import 'package:dart_server/routes/user_router.dart';
import 'package:relic/relic.dart';

class AppRouter {
  static final String _apiPrefix = '/api/auth';
  static void register(RelicApp app) {
    //Auth Route
    app.post('/login', AuthHandler.login);
    app.post('/register', AuthHandler.register);

    //Category Route
    app.attach('/$_apiPrefix/categories', categoryRouter);

    //Users Route
    app.attach('/$_apiPrefix/users', userRouter);

    //Address Route
    app.attach('/$_apiPrefix/address', addressRouter);

    //Room Route
    app.attach('/$_apiPrefix/rooms', roomRouter);
  }
}
