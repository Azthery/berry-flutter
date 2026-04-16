import 'package:flutter/material.dart';
// Importamos tu librería (asegúrate de que esté en el pubspec.yaml del example)
import 'package:berry/berry.dart';
import './src/menu_widgets.dart';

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
      // Scaffold(
      //   appBar: AppBar(
      //     title: const Text('Button Showcase'),
      //     backgroundColor: Colors.grey[200],
      //   ),
      //   body: Center(
      //     // Consumo directo del widget de la librería
      //     child: BsdButton(
      //       label: 'Botón de Prueba',
      //       type: 'secondary', // Asegúrate de que este tipo esté definido en tu sistema de diseño
      //       onPressed: () {
      //         print('¡Botón presionado!');
      //       },
      //     ),
      //   ),
      // ),
    );
  }
}