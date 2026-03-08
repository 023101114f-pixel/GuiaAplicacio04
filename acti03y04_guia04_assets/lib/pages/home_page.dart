import 'package:flutter/material.dart';
import '../data/images_data.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuestra Galería'),
        backgroundColor: Colors.black, // Estilo profesional [1]
      ),
      body: GridView.extent(
        maxCrossAxisExtent: 150.0, // Máximo de 150px por elemento [5, 7]
        padding: const EdgeInsets.all(5),
        mainAxisSpacing: 5,
        crossAxisSpacing: 5,
        children: get_imagesList(), // Llama al método que genera la lista [7]
      ),
    );
  }

  List<Widget> get_imagesList() {
    List<Widget> listImages = [];
    for (var image in images) {
      // Recorre el arreglo de URLs [8]
      listImages.add(
        GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ImagesPage(url: image), // Pasa la URL [6]
              ),
            );
          },
          child: Hero(
            tag: image, // Identificador único para la animación Hero [9]
            child: Image.network(
              image,
              fit: BoxFit.cover, // Para que la imagen llene el espacio [10]
            ),
          ),
        ),
      );
    }
    return listImages;
  }
}

class ImagesPage extends StatelessWidget {
  final String url;

  const ImagesPage({super.key, required this.url});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Imagen Detallada'),
        backgroundColor: Colors.black, // Estilo profesional [1]
      ),
      body: Center(
        child: Hero(
          tag: url, // Mismo tag para la animación Hero [9]
          child: Image.network(url), // Muestra la imagen a tamaño completo [6]
        ),
      ),
    );
  }
}
