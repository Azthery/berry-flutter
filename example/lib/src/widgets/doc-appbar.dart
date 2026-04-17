import 'package:flutter/material.dart';
import 'package:berry/berry.dart';

AppBar docAppBar(String title) {
  return AppBar(
    title: Text(title, style: TextStyle(color: Colors.white)),
    backgroundColor: BerryColors().blackberryNight,
    iconTheme: const IconThemeData(color: Colors.white),
  );
}
