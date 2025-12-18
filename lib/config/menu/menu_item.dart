import 'package:flutter/material.dart';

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
    title: 'Counter Screen',
    subTitle: 'Stateful Counter Screen',
    navigationPath: '/counter',
    icon: Icons.ac_unit_sharp,
  ),
  MenuItem(
    title: 'Buttons Screen',
    subTitle: 'Various Buttons Widgets',
    navigationPath: '/buttons',
    icon: Icons.build_circle_outlined,
  ),
  MenuItem(
    title: 'Cards Screen',
    subTitle: 'Different Cards Widgets',
    navigationPath: '/cards',
    icon: Icons.card_giftcard,
  ),
];
