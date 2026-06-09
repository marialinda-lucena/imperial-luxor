import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sqflite_common_ffi_web/sqflite_ffi_web.dart';
import 'package:sqflite/sqflite.dart';
import 'telas/tela_splash.dart';

void main() {
  if (kIsWeb) {
    databaseFactory = databaseFactoryFfiWeb;
  }
  runApp(const ImperialLuxorApp());
}

class ImperialLuxorApp extends StatelessWidget {
  const ImperialLuxorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Imperial Luxor',
      theme: ThemeData(
        fontFamily: 'Arial',
      ),
      home: const TelaSplash(),
    );
  }
}