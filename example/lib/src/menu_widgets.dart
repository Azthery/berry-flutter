import 'package:flutter/material.dart';
import './widgets/doc-appbar.dart';

/// Flutter code sample for custom list items.

class MenuWidgets extends StatelessWidget {
  const MenuWidgets({
    super.key,
    required this.thumbnail,
    required this.title,
    required this.description,
    // required this.viewCount,
  });

  final Widget thumbnail;
  final String title;
  final String description;
  // final int viewCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Expanded(flex: 2, child: Center(child: thumbnail)),
          Expanded(
            flex: 3,
            child: _VideoDescription(
              title: title,
              description: description,
              // viewCount: viewCount,
            ),
          ),
          // const Icon(Icons.more_vert, size: 16.0),
        ],
      ),
    );
  }
}

class _VideoDescription extends StatelessWidget {
  const _VideoDescription({
    required this.title,
    required this.description,
    // required this.viewCount,
  });

  final String title;
  final String description;
  // final int viewCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(5.0, 0.0, 0.0, 0.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 14.0),
          ),
          const Padding(padding: EdgeInsets.symmetric(vertical: 2.0)),
          Text(description, style: const TextStyle(fontSize: 10.0)),
          const Padding(padding: EdgeInsets.symmetric(vertical: 1.0)),
          // Text('$viewCount views', style: const TextStyle(fontSize: 10.0)),
        ],
      ),
    );
  }
}

class CustomListItemExample extends StatelessWidget {
  const CustomListItemExample({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: docAppBar('Listado de Widgets'),
      body: ListView(
        padding: const EdgeInsets.all(8.0),
        itemExtent: 106.0,
        children: [
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/button');
            },
            child: MenuWidgets(
              title: 'Button',
              thumbnail: getSimpleThumbnail('Button', Colors.blue),
              description:
                  'Widget botón con diferente tipos, tamaños y estados.',
            ),
          ),

          InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/card');
            },
            child: MenuWidgets(
            title: 'Card',
            thumbnail: getSimpleThumbnail('Card', Colors.green),
            description:
                'Widget card compuesto de encabezado, cuerpo y pie de página. Con diferente tipos de border.',
          ),
          ),

          //Input
          InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/input');
            },
            child: MenuWidgets(
            title: 'Input',
            thumbnail: getSimpleThumbnail('Input', Colors.orange),
            description:
                'Widget input con diferentes tipos de estado, tamaños y tipos de borde.',
          ),
          ),
        ],
      ),
    );
  }
}

Widget getSimpleThumbnail(String texto, Color color) {
  return Container(
    decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(14.0)),
    width: double.infinity,
    height: double.infinity,
    child: Center(
      child: Text(texto, style: TextStyle(color: Colors.white)),
    ),
  );
}
