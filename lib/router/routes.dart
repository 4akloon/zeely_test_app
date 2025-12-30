import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

import '../views/avatars/avatars_view.dart';
import '../views/home/home_view.dart';

part 'routes.g.dart';

@TypedGoRoute<HomeRoute>(path: '/')
class HomeRoute extends GoRouteData with $HomeRoute {
  const HomeRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const HomeView();
  }
}

@TypedGoRoute<AvatarsRoute>(path: '/avatars')
class AvatarsRoute extends GoRouteData with $AvatarsRoute {
  const AvatarsRoute();

  @override
  Widget build(BuildContext context, GoRouterState state) {
    return const AvatarsView();
  }
}
