import 'package:flutter/material.dart';

class Second extends StatelessWidget {
  const Second({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Second',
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
            // Texto
            const Text(
              'Welcome to the Second Screen!',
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
              child: const Text('Go back'),
            ),
          ],
        ),
      ),
    );
  }
}
