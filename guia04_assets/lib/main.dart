import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      home: Scaffold(
        appBar: AppBar(title: const Text("Mostrar imágenes")), // AppBar
        body: Center(
          child: Column(
            children: [
              SizedBox(
                height: 250.0,
                width: 450.0,
                child: Image(
                  image: AssetImage('assets/images/OIP.jpeg'),
                ), // Image
              ), // SizedBox
              SizedBox(
                height: 250.0,
                width: 450.0,
                child: Image.network(
                  'https://cdn.pixabay.com/photo/2021/11/26/20/45/lantern-6826691_1280.jpg',
                ), // Image.network
              ), // SizedBox
            ], // children
          ), // Column
        ), // Center
      ), // Scaffold
    ); // MaterialApp
  }
}
