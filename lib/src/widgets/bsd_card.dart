import 'package:flutter/material.dart';

class BsdCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? elevation;
  final Color? color;
  final ShapeBorder? shape;

  const BsdCard({
    super.key,
    required this.child,
    this.padding,
    this.elevation,
    this.color,
    this.shape,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: elevation ?? 4.0,
      color: color ?? Theme.of(context).cardColor,
      shape: shape ?? RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
      child: Padding(
        padding: padding ?? const EdgeInsets.all(16.0),
        child: child,
      ),
    );
  }
}