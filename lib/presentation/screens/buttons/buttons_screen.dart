import 'package:flutter/material.dart';
import 'package:flutter_widgets_app/presentation/widgets/buttons/button_gradient/button_gradient.dart';

class ButtonsScreen extends StatelessWidget {
  const ButtonsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorTheme = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: Text('Buttons Screen')),
      body: _ButtonsView(colorTheme: colorTheme),
    );
  }
}

class _ButtonsView extends StatelessWidget {
  const _ButtonsView({required this.colorTheme});

  final ColorScheme colorTheme;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Wrap(
        spacing: 10,
        children: [
          // Elevated Buttons
          ElevatedButton(onPressed: () {}, child: Text('Elevated Button')),
          ElevatedButton(onPressed: null, child: Text('Elevated Disabled')),
          ElevatedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.add),
            label: Text('Elevated Icon Button'),
          ),
          // Filled Buttons
          FilledButton(onPressed: () {}, child: Text('Filled Button')),
          FilledButton.icon(
            onPressed: () {},
            icon: Icon(Icons.add),
            label: Text('Filled Icon Button'),
          ),
          // Outlined Buttons
          OutlinedButton(onPressed: () {}, child: Text('Outlined Button')),
          OutlinedButton.icon(
            onPressed: () {},
            icon: Icon(Icons.add),
            label: Text('Outlined Icon Button'),
          ),
          // Text Buttons
          TextButton(onPressed: () {}, child: Text('Text Button')),
          TextButton.icon(
            onPressed: () {},
            icon: Icon(Icons.add),
            label: Text('Text Icon Button'),
          ),
          // Icon
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.add),
            color: colorTheme.primary,
          ),
          IconButton.filled(onPressed: () {}, icon: Icon(Icons.add)),
          IconButton.filledTonal(onPressed: () {}, icon: Icon(Icons.add)),
          IconButton.outlined(
            onPressed: () {},
            icon: Icon(Icons.add),
            color: colorTheme.primary,
          ),
          // Custom Gradient Button
          ButtonGradient(
            text: 'Gradient Button',
            // colosgradient: [Colors.blue, Colors.purple],
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
