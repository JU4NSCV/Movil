import 'package:flutter/material.dart';

class Filas extends StatelessWidget {
  const Filas({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Componentes de filas',
          style: TextStyle(
            color: Color.fromARGB(255, 62, 43, 35),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Fila centrada
              const Text(
                'Row con MainAxisAlignment.center',
                style: TextStyle(
                  color: Color.fromARGB(255, 130, 105, 92),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 247, 239, 230),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.home,
                        size: 40, color: Color.fromARGB(255, 176, 86, 58)),
                    SizedBox(width: 10),
                    Icon(Icons.settings,
                        size: 40, color: Color.fromARGB(255, 201, 150, 70)),
                    SizedBox(width: 10),
                    Icon(Icons.person,
                        size: 40, color: Color.fromARGB(255, 107, 128, 86)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Fila con espacio parejo
              const Text(
                'Row con MainAxisAlignment.spaceEvenly',
                style: TextStyle(
                  color: Color.fromARGB(255, 130, 105, 92),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 247, 239, 230),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Icon(Icons.home,
                        size: 40, color: Color.fromARGB(255, 176, 86, 58)),
                    Icon(Icons.settings,
                        size: 40, color: Color.fromARGB(255, 201, 150, 70)),
                    Icon(Icons.person,
                        size: 40, color: Color.fromARGB(255, 107, 128, 86)),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              // Fila con extremos
              const Text(
                'Row con MainAxisAlignment.spaceBetween',
                style: TextStyle(
                  color: Color.fromARGB(255, 130, 105, 92),
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(255, 247, 239, 230),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Izquierda', style: TextStyle(fontSize: 16)),
                    Text('Derecha', style: TextStyle(fontSize: 16)),
                  ],
                ),
              ),
              const SizedBox(height: 24),
              // Volver
              Center(
                child: ElevatedButton(
                  style: ButtonStyle(
                    overlayColor: WidgetStateProperty.resolveWith<Color?>((
                      states,
                    ) {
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
              ),
            ],
          ),
        ),
      ),
    );
  }
}
