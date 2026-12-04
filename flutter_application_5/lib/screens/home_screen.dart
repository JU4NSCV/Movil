import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Home Screen',
          style: TextStyle(
            color: Color.fromARGB(255, 62, 43, 35),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView(
        children: [
          // Encabezado
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Componentes',
                  style: TextStyle(
                    color: Color.fromARGB(255, 62, 43, 35),
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Explora los widgets básicos de Flutter',
                  style: TextStyle(
                      color: Color.fromARGB(255, 130, 105, 92), fontSize: 14),
                ),
              ],
            ),
          ),
          // Lista de accesos
          ListTile(
            leading: const Icon(
              Icons.home,
              color: Color.fromARGB(255, 176, 86, 58),
            ),
            title: const Text('Go to Home'),
            onTap: () {
              Navigator.pushNamed(context, '/home');
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.image,
              color: Color.fromARGB(255, 176, 86, 58),
            ),
            title: const Text('Componentes de imágenes'),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: Color.fromARGB(255, 190, 165, 150),
            ),
            onTap: () {
              Navigator.pushNamed(context, '/imagenes');
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.tab,
              color: Color.fromARGB(255, 176, 86, 58),
            ),
            title: const Text('Componentes de columnas'),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: Color.fromARGB(255, 190, 165, 150),
            ),
            onTap: () {
              Navigator.pushNamed(context, '/columnas');
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.table_rows,
              color: Color.fromARGB(255, 176, 86, 58),
            ),
            title: const Text('Componentes de Filas'),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: Color.fromARGB(255, 190, 165, 150),
            ),
            onTap: () {
              Navigator.pushNamed(context, '/filas');
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.data_object,
              color: Color.fromARGB(255, 176, 86, 58),
            ),
            title: const Text('Lectura de archivos JSON'),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: Color.fromARGB(255, 190, 165, 150),
            ),
            onTap: () {
              Navigator.pushNamed(context, '/productos');
            },
          ),
          ListTile(
            leading: const Icon(
              Icons.cloud,
              color: Color.fromARGB(255, 176, 86, 58),
            ),
            title: const Text('Lugares de Colombia (Firebase)'),
            trailing: const Icon(
              Icons.chevron_right_rounded,
              color: Color.fromARGB(255, 190, 165, 150),
            ),
            onTap: () {
              Navigator.pushNamed(context, '/lugares');
            },
          ),
        ],
      ),
    );
  }
}
