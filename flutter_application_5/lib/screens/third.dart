import 'package:flutter/material.dart';

class Third extends StatelessWidget {
  const Third({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Buttons en Flutter',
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
            TextButton.icon(
              onPressed: () {
                // Acción al presionar el botón
              },
              icon: const Icon(Icons.add),
              label: const Text('Botón de Texto'),
            ),
            const SizedBox(height: 12),
            ElevatedButton.icon(
              onPressed: () {
                // Acción al presionar el botón
              },
              icon: const Icon(Icons.add),
              label: const Text('Botón Elevado'),
            ),
            const SizedBox(height: 12),
            IconButton(
              icon: const Icon(Icons.favorite),
              onPressed: () {
                // Acción al presionar el botón
              },
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () {
                // Acción al presionar el botón
              },
              child: const Text('Botón Outlined'),
            ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                // Acción al presionar el botón
              },
              child: const Text('Botón de Texto'),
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
