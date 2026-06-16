import 'package:flutter/cupertino.dart';

class BsdInput extends StatefulWidget {
  final Widget label;
  const BsdInput({super.key, this.label = const Text('Label')});

  @override
  State<BsdInput> createState() => _BsdInputState();
}

class _BsdInputState extends State<BsdInput> {
  final FocusNode _focusNode = FocusNode();
  bool _isFocused = false;

  @override
  void initState() {
    super.initState();
    // Escuchamos el estado del foco para cambiar el color del borde de forma dinámica
    _focusNode.addListener(() {
      setState(() {
        _isFocused = _focusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Definimos los colores manualmente sin depender de Theme.of(context) de Material
    const Color colorMorado = Color(0xFF7B1FA2);
    const Color colorGris = Color(0xFF757575);

    return Semantics(
      label: "Campo de entrada para Nombre",
      container: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Label interactivo superior
          GestureDetector(
            onTap: () => _focusNode.requestFocus(),
            behavior: HitTestBehavior.opaque,
            child: ExcludeSemantics(
              child: Padding(
                padding: const EdgeInsets.only(left: 4.0, bottom: 6.0),
                child: widget.label,
              ),
            ),
          ),

          // 2. Input basado en Cupertino (Estilo agnóstico/iOS, libre de Material)
          CupertinoTextField(
            focusNode: _focusNode,
            placeholder: 'Ingresa tu nombre',
            placeholderStyle: const TextStyle(color: colorGris, fontSize: 16),
            style: const TextStyle(color: Color(0xFF000000), fontSize: 16),
            padding: const EdgeInsets.symmetric(
              horizontal: 12.0,
              vertical: 16.0,
            ),

            // Dibujamos el borde manualmente simulando el comportamiento anterior
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.0),
              border: Border.all(
                color: colorMorado,
                width: _isFocused ? 2.0 : 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
