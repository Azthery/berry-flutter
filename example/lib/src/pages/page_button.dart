import 'package:flutter/material.dart';
import 'package:berry/berry.dart';

class PageButton extends StatelessWidget {
  const PageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Button Page'),
      ),
      body: Center(
        child: BsdButton(
          label: 'Botón de Prueba',
          type: 'secondary', // Asegúrate de que este tipo esté definido en tu sistema de diseño
          onPressed: () {
            print('¡Botón presionado!');
          },
        ),
      ),
    );
  }
}