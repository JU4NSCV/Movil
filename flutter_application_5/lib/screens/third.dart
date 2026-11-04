import 'package:flutter/material.dart';

class Third extends StatelessWidget {
  const Third({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Buttons en Flutter',
          style: TextStyle(color: Color.fromARGB(255, 147, 4, 4)),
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
            ElevatedButton.icon(
              onPressed: () {
                // Acción al presionar el botón
              },
              icon: const Icon(Icons.add),
              label: const Text('Botón Elevado'),
            ),
            IconButton(
              icon: const Icon(Icons.favorite),
              onPressed: () {
                // Acción al presionar el botón
              },
            ),
            OutlinedButton(
              onPressed: () {
                // Acción al presionar el botón
              },
              child: const Text('Botón Outlined'),
            ),
            TextButton(
              onPressed: () {
                // Acción al presionar el botón
              },
              child: const Text('Botón de Texto'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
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
