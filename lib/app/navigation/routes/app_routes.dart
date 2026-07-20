import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:native_device_inspector/core/constants/routes_constants.dart';
import 'package:native_device_inspector/features/overview/presentation/pages/overview_page.dart';

final List<GoRoute> appRoutes = [
  GoRoute(
    path: RoutesConstants.overview,
    builder: (BuildContext context, GoRouterState state) => OverviewPage(),
  ),
];
