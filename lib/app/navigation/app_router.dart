import 'package:go_router/go_router.dart';
import 'package:native_device_inspector/app/navigation/routes/app_routes.dart';
import 'package:native_device_inspector/app/navigation/routes/resources_routes.dart';
import 'package:native_device_inspector/core/constants/routes_constants.dart';

abstract class AppRouter {
  static final router = GoRouter(
    initialLocation: RoutesConstants.overview,
    debugLogDiagnostics: true,
    routes: [...appRoutes, ...resourcesRoutes],
  );
}
