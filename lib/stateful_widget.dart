import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const Scaffold(
        body: Center(
          // Kita memanggil widget Stateful kita di sini
          child: BiggerText(text: "Hello world!"), 
        ),
      ),
    );
  }
}

// --- INI ADALAH STATEFFUL WIDGET ---
class BiggerText extends StatefulWidget {
  final String text;
  const BiggerText({Key? key, required this.text}) : super(key: key);

  @override
  _BiggerTextState createState() => _BiggerTextState();
}

class _BiggerTextState extends State<BiggerText> {
  // State untuk menyimpan ukuran font
  double _textSize = 16.0; 

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: <Widget>[
        // Teks yang ukurannya mengambil dari variabel _textSize
        Text(
          widget.text, 
          style: TextStyle(fontSize: _textSize),
        ),
        const SizedBox(height: 20), // Jarak spasi
        ElevatedButton(
          child: const Text("Perbesar"),
          onPressed: () {
            // setState berfungsi untuk memberi tahu Flutter bahwa ada data yang berubah
            setState(() {
              _textSize = 32.0; // Mengubah ukuran font menjadi 32
            });
          },
        )
      ],
    );
  }
}