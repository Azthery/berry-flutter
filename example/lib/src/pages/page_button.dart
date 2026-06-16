import 'package:flutter/material.dart';
import 'package:berry/berry.dart';
import '../widgets/doc-appbar.dart';

class PageButton extends StatelessWidget {
  const PageButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: docAppBar('Widget - Button'),
      body: SingleChildScrollView(
        child: Column(
          spacing: 24.0,
          children: [
            //TIPO DE BOTONES
            Text('Tipo', style: Theme.of(context).textTheme.headlineSmall),
            Column(
              spacing: 16.0,
              children: [
                Center(
                  child: BsdButton(
                    label: 'Filled Button',
                    type:
                        'filled', // Asegúrate de que este tipo esté definido en tu sistema de diseño
                    onPressed: () {
                      print('¡Botón presionado!');
                    },
                  ),
                ),
                Center(
                  child: BsdButton(
                    label: 'Outlined Button',
                    type:
                        'outlined', // Asegúrate de que este tipo esté definido en tu sistema de diseño
                    onPressed: () {
                      print('¡Botón presionado!');
                    },
                  ),
                ),
                Center(
                  child: BsdButton(
                    label: 'Tonal Button',
                    type:
                        'tonal', // Asegúrate de que este tipo esté definido en tu sistema de diseño
                    onPressed: () {
                      print('¡Botón presionado!');
                    },
                  ),
                ),
              ],
            ),

            // BOTONES DISABLED
            Text(
              'Deshabilitado',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            Column(
              spacing: 16.0,
              children: [
                Center(
                  child: BsdButton(
                    label: 'Filled Button',
                    disabled: true,
                    type:
                        'filled', // Asegúrate de que este tipo esté definido en tu sistema de diseño
                    onPressed: () {
                      print('¡Botón presionado!');
                    },
                  ),
                ),
                Center(
                  child: BsdButton(
                    label: 'Outlined Button',
                    disabled: true,
                    type:
                        'outlined', // Asegúrate de que este tipo esté definido en tu sistema de diseño
                    onPressed: () {
                      print('¡Botón presionado!');
                    },
                  ),
                ),
                Center(
                  child: BsdButton(
                    label: 'Tonal Button',
                    disabled: true,
                    type:
                        'tonal', // Asegúrate de que este tipo esté definido en tu sistema de diseño
                    onPressed: () {
                      print('¡Botón presionado!');
                    },
                  ),
                ),
              ],
            ),

            //TAMAÑO DE BOTONES
            Text('Tamaño', style: Theme.of(context).textTheme.headlineSmall),
            Column(
              spacing: 16.0,
              children: [
                Center(
                  child: BsdButton(
                    label: 'Grande',
                    size: 'large',
                    type:
                        'filled', // Asegúrate de que este tipo esté definido en tu sistema de diseño
                    onPressed: () {
                      print('¡Botón presionado!');
                    },
                  ),
                ),
                Center(
                  child: BsdButton(
                    label: 'Medium',
                    size: 'medium',
                    type:
                        'filled', // Asegúrate de que este tipo esté definido en tu sistema de diseño
                    onPressed: () {
                      print('¡Botón presionado!');
                    },
                  ),
                ),
                Center(
                  child: BsdButton(
                    label: 'Small',
                    size: 'small',
                    type:
                        'filled', // Asegúrate de que este tipo esté definido en tu sistema de diseño
                    onPressed: () {
                      print('¡Botón presionado!');
                    },
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
