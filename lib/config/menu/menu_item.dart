import 'package:flutter/material.dart';
import 'package:flutter_widgets_app/config/router/routes_path/routes_path.dart';

class MenuItem {
  final String title;
  final String subTitle;
  final String navigationPath;
  final IconData icon;

  MenuItem({
    required this.title,
    required this.navigationPath,
    required this.subTitle,
    required this.icon,
  });
}

final menuItems = <MenuItem>[
  MenuItem(
    title: 'Buttons Screen',
    subTitle: 'Various Buttons Widgets',
    navigationPath: RoutesPath.buttons,
    icon: Icons.build_circle_outlined,
  ),
  MenuItem(
    title: 'Cards Screen',
    subTitle: 'Different Cards Widgets',
    navigationPath: RoutesPath.cards,
    icon: Icons.card_giftcard,
  ),
  MenuItem(
    title: 'Animations Screen',
    subTitle: 'Flutter Animation Widgets',
    navigationPath: RoutesPath.animations,
    icon: Icons.animation_outlined,
  ),
];
