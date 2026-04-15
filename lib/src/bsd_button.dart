import 'package:flutter/material.dart';

class ButtonType {
  static const primary = 'primary';
  static const secondary = 'secondary';
  // Agrega más tipos según tu sistema de diseño
}

class BsdButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final String type;

  const BsdButton({
    super.key,
    required this.label,
    this.onPressed,
    required this.type,
  });

  @override
  Widget build(BuildContext context) {

    final buttonStyles = {
      'primary': ElevatedButton.styleFrom(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      'secondary': ElevatedButton.styleFrom(
        backgroundColor: Colors.grey[300],
        foregroundColor: Colors.black,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      // Agrega más estilos según los tipos definidos
    };
    // Aquí defines el estilo único de tu sistema de diseño
    return ElevatedButton(
      style: buttonStyles[type] ?? ElevatedButton.styleFrom(
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
      onPressed: onPressed,
      child: Text(label.toUpperCase()),
    );
  }
}