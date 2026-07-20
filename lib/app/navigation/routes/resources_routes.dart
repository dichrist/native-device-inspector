import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:native_device_inspector/core/constants/routes_constants.dart';

final List<GoRoute> resourcesRoutes = [
  GoRoute(
    path: RoutesConstants.bluetooth,
    builder: (BuildContext context, GoRouterState state) => Container(),
  ),
  GoRoute(
    path: RoutesConstants.wifi,
    builder: (BuildContext context, GoRouterState state) => Container(),
  ),
];
