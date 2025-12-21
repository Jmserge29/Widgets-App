import 'package:flutter/material.dart';
import 'package:flutter_widgets_app/utils/consts/cards/cards_list.dart';

class CardsScreen extends StatelessWidget {
  const CardsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Cards Screen')),
      body: _CardsView(),
    );
  }
}

class _CardsView extends StatelessWidget {
  const _CardsView();

  @override
  Widget build(BuildContext context) {
    final colorTheme = Theme.of(context).colorScheme;
    return SingleChildScrollView(
      child: Column(
        children: [
          // Basic Cards
          ...cardsList.map(
            (card) =>
                _CustomCard(elevation: card['elevation'], label: card['label']),
          ),
          // Border Shape Card
          ...cardsList.map(
            (card) => _CustomCard(
              elevation: card['elevation'],
              borderColor: colorTheme.secondary,
              label: card['label'],
            ),
          ),
          // Background Color Card
          ...cardsList.map(
            (card) => _CustomCard(
              elevation: card['elevation'],
              backgroundColor: Colors.amber,
              label: card['label'],
            ),
          ),
          // Image Card
          ...cardsList.map(
            (card) => _CustomCard(
              elevation: card['elevation'],
              backgroundImageUrl:
                  'https://www.univision.com/_next/image?url=https%3A%2F%2Fuvn-brightspot.s3.amazonaws.com%2Fassets%2Fvixes%2Fbtg%2Fcuriosidades.batanga.com%2Ffiles%2FComo-se-forma-la-nieve-2.jpg&w=1280&q=75',
              label: card['label'],
            ),
          ),
          SizedBox.fromSize(size: Size.fromHeight(25)),
        ],
      ),
    );
  }
}

class _CustomCard extends StatelessWidget {
  final double? elevation;
  final String? label;
  final Color borderColor;
  final Color? backgroundColor;
  final String? backgroundImageUrl;

  const _CustomCard({
    this.elevation = 1.0,
    this.backgroundColor,
    this.backgroundImageUrl,
    this.label = 'Default Card',
    this.borderColor = Colors.transparent,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.hardEdge,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: borderColor, width: 1.0),
        borderRadius: BorderRadius.circular(12.0),
      ),
      surfaceTintColor: backgroundColor,
      elevation: elevation,
      child: backgroundImageUrl != null
          ? Stack(
              children: [
                Image.network(backgroundImageUrl!),
                Align(
                  alignment: Alignment.topRight,
                  child: Container(
                    margin: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.black45,
                      shape: BoxShape.circle,
                    ),
                    child: Padding(
                      padding: EdgeInsets.all(4.0),
                      child: Icon(
                        Icons.more_vert_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            )
          : Padding(
              padding: EdgeInsets.all(18.0),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: Icon(Icons.more_vert_outlined),
                  ),
                  Align(
                    alignment: Alignment.centerLeft,
                    child: Text('Card $label'),
                  ),
                ],
              ),
            ),
    );
  }
}
