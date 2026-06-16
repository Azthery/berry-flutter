import 'package:flutter/material.dart';
import 'package:berry/berry.dart';
import '../widgets/doc-appbar.dart';

class PageCard extends StatelessWidget {
  const PageCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: docAppBar('Widget - Card'),
      body: Center(
        // child: Card(
        //   child: Padding(
        //     padding: const EdgeInsets.all(16.0),
        //     child: Text('Este es un ejemplo de Card'),
        //   ),
        // ),
        child: BsdCard(
          child: Text('Este es un ejemplo de BsdCard'),
          
        ),
      ),
    );
  }
}