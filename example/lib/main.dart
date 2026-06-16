import 'package:example/src/pages/page_input.dart';
import 'package:flutter/material.dart';
// Importamos tu librería (asegúrate de que esté en el pubspec.yaml del example)
import './src/menu_widgets.dart';
import './src/pages/page_button.dart';
import './src/pages/page_card.dart';

void main() {
  runApp(const ShowcaseApp());
}

class ShowcaseApp extends StatelessWidget {
  const ShowcaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Design System Showcase',
      home: CustomListItemExample(),
      routes: {
        '/button': (context) => const PageButton(),
        '/card': (context) => const PageCard(),
        '/input': (context) => const PageInput(),
      },
    );
  }
}

