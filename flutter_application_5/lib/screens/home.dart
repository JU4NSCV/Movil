import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home',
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
            // Bienvenida
            const Icon(
              Icons.home,
              size: 48,
              color: Color.fromARGB(255, 176, 86, 58),
            ),
            const SizedBox(height: 16),
            const Text(
              'Welcome to the Home Screen!',
              style: TextStyle(
                color: Color.fromARGB(255, 62, 43, 35),
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'This is a simple Flutter application.',
              style: TextStyle(
                  color: Color.fromARGB(255, 130, 105, 92), fontSize: 16),
            ),
            const SizedBox(height: 24),
            // Accesos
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
                Navigator.pushNamed(context, '/second');
              },
              child: const Text('Go to Second'),
            ),
            const SizedBox(height: 12),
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
                Navigator.pushNamed(context, '/third');
              },
              child: const Text('Go to Third'),
            ),
            const SizedBox(height: 12),
            // Camara
            ElevatedButton.icon(
              style: ButtonStyle(
                overlayColor: WidgetStateProperty.resolveWith<Color?>((states) {
                  if (states.contains(WidgetState.hovered)) {
                    return Colors.black12;
                  }
                  return null;
                }),
              ),
              onPressed: () {
                Navigator.pushNamed(context, '/camara');
              },
              icon: const Icon(Icons.camera_alt),
              label: const Text('Cámara'),
            ),
            const SizedBox(height: 12),
            // Volver
            OutlinedButton(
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
              child: const Text('Go back'),
            ),
          ],
        ),
      ),
    );
  }
}
