import 'package:flutter/material.dart';
// Kita memanggil kedua file yang sudah Anda buat
import 'stateless_widget.dart';
import 'stateful_widget.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Praktikum Modul 13',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Scaffold(
        body: Center(
          child: Heading(text: "Ini Stateless Widget"),
        ),
      ),
    );
  }
}