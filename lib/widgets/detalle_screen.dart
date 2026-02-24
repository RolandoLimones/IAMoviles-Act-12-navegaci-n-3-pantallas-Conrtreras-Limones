import 'package:flutter/material.dart';

class PantallaProducto extends StatelessWidget {
  const PantallaProducto({super.key});

  @override
  Widget build(BuildContext context) {
    final Color pastelRed = const Color.fromARGB(255, 255, 128, 128);

    return Scaffold(
      appBar: AppBar(
        backgroundColor: pastelRed,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(12.0),
          child: InkWell(
            onTap: () {
              Navigator.pushNamed(context, '/');
            },
            child: Image.network(
              'https://raw.githubusercontent.com/RolandoLimones/imagenes_Act9_Flutter/refs/heads/main/volver.png',
              errorBuilder: (context, error, stackTrace) =>
                  const Icon(Icons.arrow_back, color: Colors.white),
            ),
          ),
        ),
      ),
      body: Column(
        children: [

          Container(
            width: double.infinity,
            height: 220,
            padding: const EdgeInsets.all(15),
            child: Image.network(
              'https://raw.githubusercontent.com/RolandoLimones/imagenes_Act9_Flutter/refs/heads/main/croquetas.png',
              fit: BoxFit.contain,
            ),
          ),
                    // Descripción del producto
          const Padding(
            padding: EdgeInsets.symmetric(vertical: 5),
            child: Text(
              "Croquetas 500gr",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 10),
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {},
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Colors.blue),
                      backgroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text("Comprar", style: TextStyle(color: Colors.blue, fontSize: 16)),
                  ),
                ),
                const SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                    ),
                    child: const Text("Agregar al carrito", style: TextStyle(color: Colors.white, fontSize: 16)),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),

          Container(
            color: pastelRed,
            height: 70,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildBottomImage(
                    'https://raw.githubusercontent.com/RolandoLimones/imagenes_Act9_Flutter/refs/heads/main/icono.png',
                    Icons.pets),
                _buildBottomImage(
                    'https://raw.githubusercontent.com/RolandoLimones/imagenes_Act9_Flutter/refs/heads/main/avatar.png',
                    Icons.person),
                _buildBottomImage(
                    'https://raw.githubusercontent.com/RolandoLimones/imagenes_Act9_Flutter/refs/heads/main/carrito.png',
                    Icons.shopping_cart),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomImage(String url, IconData fallback) {
    return SizedBox(
      width: 50,
      height: 50,
      child: Image.network(
        url,
        errorBuilder: (context, error, stackTrace) =>
            Icon(fallback, color: Colors.white),
      ),
    );
  }
}