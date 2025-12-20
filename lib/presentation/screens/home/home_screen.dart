import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_widgets_app/config/menu/menu_item.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Flutter Widgets App')),
      body: _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: menuItems.length,
      itemBuilder: (context, index) {
        final menuItem = menuItems[index];
        return (_ListTitleMenu(menuItem: menuItem));
      },
    );
  }
}

class _ListTitleMenu extends StatelessWidget {
  final MenuItem menuItem;
  const _ListTitleMenu({required this.menuItem});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return ListTile(
      splashColor: theme.colorScheme.primary.withOpacity(0.1),
      trailing: Icon(Icons.arrow_forward_ios, color: theme.colorScheme.primary),
      leading: Icon(menuItem.icon, color: theme.colorScheme.primary),
      title: Text(menuItem.title),
      subtitle: Text(menuItem.subTitle),
      onTap: () {
        context.push(menuItem.navigationPath);
      },
    );
  }
}
