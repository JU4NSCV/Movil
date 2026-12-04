import 'package:flutter/material.dart';

class Columnas extends StatelessWidget {
  const Columnas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Column Screen',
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
              'Widget de la columna',
              style: TextStyle(
                color: Color.fromARGB(255, 62, 43, 35),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Tres cajas apiladas',
              style: TextStyle(
                  color: Color.fromARGB(255, 130, 105, 92), fontSize: 14),
            ),
            const SizedBox(height: 24),
            // Cajas apiladas
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 251, 233, 226),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Box 1',
                  style: TextStyle(
                    color: Color.fromARGB(255, 176, 86, 58),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 247, 238, 214),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Box 2',
                  style: TextStyle(
                    color: Color.fromARGB(255, 150, 105, 40),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                color: const Color.fromARGB(255, 232, 238, 224),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Center(
                child: Text(
                  'Box 3',
                  style: TextStyle(
                    color: Color.fromARGB(255, 90, 115, 75),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
