import 'package:flutter/material.dart';
import '../assets/bsd_colors.dart';

final berryColors = BerryColors();

class ButtonType {
  static const filled = 'filled';
  static const outlined = 'outlined';
  // Agrega más tipos según tu sistema de diseño
}

class BsdButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final String type;
  final bool disabled;
  final String size;

  const BsdButton({
    super.key,
    required this.label,
    this.onPressed,
    required this.type,
    this.disabled = false,
    this.size = 'medium', // Valor por defecto
  });

  

  @override
  Widget build(BuildContext context) {

    final sizeWidget = {
      'small': ButtonSize.small,
      'medium': ButtonSize.medium,
      'large': ButtonSize.large,
    }[size] ?? ButtonSize.medium; // Valor por defecto si el tamaño no es válido

    final buttonStyles = {
      'filled': ElevatedButton.styleFrom(
        minimumSize: sizeWidget,
        backgroundColor: disabled ? FilledColors().disabledBackground : FilledColors().backgroud,
        foregroundColor: disabled ? FilledColors().disabledText : FilledColors().text,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        side: BorderSide(color: disabled ? FilledColors().disabledBorder : FilledColors().border, width: 2),
      ),
      'outlined': ElevatedButton.styleFrom(
        minimumSize: sizeWidget,
        backgroundColor: disabled ? OutlinedColors().disabledBackground : OutlinedColors().backgroud,
        foregroundColor: disabled ? OutlinedColors().disabledText : OutlinedColors().text,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        side: BorderSide(color: disabled ? OutlinedColors().disabledBorder : OutlinedColors().border, width: 2),
      ),
      'tonal': ElevatedButton.styleFrom(
        minimumSize: sizeWidget,
        backgroundColor: disabled ? TonalColors().disabledBackground : TonalColors().backgroud,
        foregroundColor: disabled ? TonalColors().disabledText : TonalColors().text,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
        side: BorderSide(color: disabled ? TonalColors().disabledBorder : TonalColors().border, width: 2),
      ),
      // Agrega más estilos según los tipos definidos
    };
    // Aquí defines el estilo único de tu sistema de diseño
    return ElevatedButton(
      style: buttonStyles[type],
      onPressed: onPressed,
      child: Text(label),
    );
  }
}


class ButtonSize {
  static const small = Size(108, 38);
  static const medium = Size(200, 48);
  static const large = Size(240, 52);
}