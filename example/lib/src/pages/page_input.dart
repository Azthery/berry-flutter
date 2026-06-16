import 'package:flutter/material.dart';
import 'package:berry/berry.dart';
import '../widgets/doc-appbar.dart';
import 'package:flutter/cupertino.dart';

class PageInput extends StatelessWidget {
  const PageInput({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: docAppBar('Widget - Input'),
      body: Center(
        // child: BsdInput(
        //   label: 'Nombre',
        //   hintText: 'Ingresa tu nombre',
        //   onChanged: (value) {
        //     print('Valor ingresado: $value');
        //   },
        // ),
        // child: 
        // TextFormField(
        //   decoration: InputDecoration(
        //     label: Text('Nombre'),
        //     floatingLabelBehavior: FloatingLabelBehavior.always,
        //     floatingLabelAlignment: FloatingLabelAlignment.start,
        //     labelStyle: TextStyle(
        //       fontSize: 20,
        //     ),
            
        //     border: OutlineInputBorder(),
        //   ),
        //   onChanged: (value) {
        //     print('Valor ingresado: $value');
        //   },
        // ),
        child: BsdInput(
          label: Text(
            'Nombre',
            style: TextStyle(
              color: Color(0xFF7B1FA2),
              fontWeight: FontWeight.w500,
              fontSize: 14,
              decoration: TextDecoration.none, // Quita la línea amarilla de Flutter en texto sin Material
            ),
          ),
        ),
      ),
    );
  }
}

// class BsdInput extends StatefulWidget {
//   const BsdInput({Key? key}) : super(key: key);

//   @override
//   State<BsdInput> createState() => _BsdInputState();
// }

// class _BsdInputState extends State<BsdInput> {
//   final FocusNode _focusNode = FocusNode();
//   bool _isFocused = false;

//   @override
//   void initState() {
//     super.initState();
//     // Escuchamos el estado del foco para cambiar el color del borde de forma dinámica
//     _focusNode.addListener(() {
//       setState(() {
//         _isFocused = _focusNode.hasFocus;
//       });
//     });
//   }

//   @override
//   void dispose() {
//     _focusNode.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     // Definimos los colores manualmente sin depender de Theme.of(context) de Material
//     const Color colorMorado = Color(0xFF7B1FA2); 
//     const Color colorGris = Color(0xFF757575);

//     return Semantics(
//       label: "Campo de entrada para Nombre",
//       container: true,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           // 1. Label interactivo superior
//           GestureDetector(
//             onTap: () => _focusNode.requestFocus(),
//             behavior: HitTestBehavior.opaque,
//             child: ExcludeSemantics(
//               child: Padding(
//                 padding: const EdgeInsets.only(left: 4.0, bottom: 8.0),
//                 child: Text(
//                   'Nombre',
//                   style: const TextStyle(
//                     color: colorMorado,
//                     fontWeight: FontWeight.w500,
//                     fontSize: 14,
//                     decoration: TextDecoration.none, // Quita la línea amarilla de Flutter en texto sin Material
//                   ),
//                 ),
//               ),
//             ),
//           ),
          
//           // 2. Input basado en Cupertino (Estilo agnóstico/iOS, libre de Material)
//           CupertinoTextField(
//             focusNode: _focusNode,
//             placeholder: 'Ingresa tu nombre',
//             placeholderStyle: const TextStyle(color: colorGris, fontSize: 16),
//             style: const TextStyle(color: Color(0xFF000000), fontSize: 16),
//             padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 16.0),
            
//             // Dibujamos el borde manualmente simulando el comportamiento anterior
//             decoration: BoxDecoration(
//               borderRadius: BorderRadius.circular(4.0),
//               border: Border.all(
//                 color: colorMorado,
//                 width: _isFocused ? 2.0 : 1.5,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }