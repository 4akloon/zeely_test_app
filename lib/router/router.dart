import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import 'routes.dart';

final rootKey = GlobalKey<NavigatorState>();

final router = GoRouter(
  initialLocation: const HomeRoute().location,
  navigatorKey: rootKey,
  routes: $appRoutes,
  debugLogDiagnostics: kDebugMode,
);
