import 'package:flutter/material.dart';

class Imagenes extends StatelessWidget {
  const Imagenes({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Screen 2',
          style: TextStyle(
            color: Color.fromARGB(255, 62, 43, 35),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Titulo
            const Text(
              'Widget de la imagen',
              style: TextStyle(
                color: Color.fromARGB(255, 62, 43, 35),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Imagen local desde assets',
              style: TextStyle(
                  color: Color.fromARGB(255, 130, 105, 92), fontSize: 14),
            ),
            const SizedBox(height: 24),
            // Imagen con marco
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 240, 228, 214),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Image(
                image: AssetImage('assets/images/turismo.webp'),
                width: 300,
                height: 170,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 24),
            // Volver
            ElevatedButton(
              style: ButtonStyle(
                overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(WidgetState.hovered)) {
                    return Colors.black12;
                  }
                  return null;
                }),
              ),
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Go Back'),
            ),
          ],
        ),
      ),
    );
  }
}
