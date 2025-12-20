import 'package:flutter_widgets_app/config/router/routes_name/routes_name.dart';
import 'package:flutter_widgets_app/config/router/routes_path/routes_path.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_widgets_app/presentation/screens/screens.dart';

final appRoter = GoRouter(
  initialLocation: RoutesPath.home,
  routes: List<RouteBase>.of([
    GoRoute(
      name: RoutesName.home,
      path: RoutesPath.home,
      builder: (context, state) => const HomeScreen(),
    ),
    GoRoute(
      name: RoutesName.animations,
      path: RoutesPath.animations,
      builder: (context, state) => const AnimationScreen(),
    ),
    GoRoute(
      name: RoutesName.cards,
      path: RoutesPath.cards,
      builder: (context, state) => const CardsScreen(),
    ),
    GoRoute(
      name: RoutesName.buttons,
      path: RoutesPath.buttons,
      builder: (context, state) => const ButtonsScreen(),
    ),
  ]),
);
