import 'package:flutter/material.dart';
// Importamos los archivos desde la carpeta widgets
import 'widgets/alimentos_screen.dart';
import 'widgets/detalle_screen.dart';
import 'widgets/juguetes_screen.dart';

void main() {
  runApp(const Petco());
}

class Petco extends StatelessWidget {
  const Petco({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const PantallaComida(),
        '/producto': (context) => const PantallaProducto(),
        '/juguetes': (context) => const PantallaJuguetes(),
      },
    );
  }
}