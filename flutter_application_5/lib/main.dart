import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'firebase_options.dart';
import 'screens/home.dart';
import 'screens/imagenes.dart';
import 'screens/columnas.dart';
import 'screens/filas.dart';
import 'screens/second.dart';
import 'screens/third.dart';
import 'screens/productos.dart';
import 'screens/camara.dart';
import 'pages/list_lugares.dart';
import 'pages/add_lugares.dart';
import 'pages/edit_lugares.dart';
import '/splash.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
            seedColor: const Color.fromARGB(255, 176, 86, 58)),
      ),
      home: const Splash(),
      routes: {
        '/home': (context) => const Home(),
        '/imagenes': (context) => const Imagenes(),
        '/columnas': (context) => const Columnas(),
        '/filas': (context) => const Filas(),
        '/second': (context) => const Second(),
        '/third': (context) => const Third(),
        '/productos': (context) => const Productos(),
        '/camara': (context) => const Camara(),
        '/lugares': (context) => const ListLugares(),
        '/add': (context) => const AddLugar(),
        '/edit': (context) => const EditLugar(),
      },
    );
  }
}
