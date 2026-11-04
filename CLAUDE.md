# CLAUDE.md

Repositorio de estudio de Flutter para móvil. Este archivo describe **solo lo que ya se ha trabajado** aquí. Si algo no está en este repo o en la guía (`README.md`), no se ha visto todavía: no lo asumas, no lo introduzcas y pregunta antes de salirte de este alcance (por ejemplo, otros paquetes, gestores de estado, backend, etc.).

## Estructura

- `flutter_application_5/` — proyecto de práctica (el que se ha desarrollado).
- `Prueba/` — proyecto Flutter con la plantilla del contador (`MyHomePage` con `FloatingActionButton`), sin cambios propios.
- `README.md` — guía de estudio para recrear un wireframe en Flutter. Es la referencia de lo que se ha visto en clase; úsala como fuente de verdad del nivel y estilo esperado.

## flutter_application_5

- `lib/main.dart` — `MyApp` (`StatelessWidget`) con `MaterialApp`, tema `ColorScheme.fromSeed(seedColor: Colors.deepPurple)`, `debugShowCheckedModeBanner: false`, `home: Home()` y rutas con nombre `/home`, `/screen2`, `/third`.
- `lib/assets.dart` — constante `kTurismoImage` con la ruta de la imagen en `assets/images/`.
- `lib/screens/home.dart` — `Home`: textos, fila de iconos (`Row`), botón deshabilitado (`onPressed: null`), botones que navegan con `Navigator.pushNamed`, carrusel horizontal (`ListView` con `scrollDirection: Axis.horizontal` dentro de un `SizedBox` de alto fijo) y bloque vertical de imágenes. Todo dentro de `Center` > `SingleChildScrollView` > `Column`. Imágenes con `ClipRRect`, `BoxFit.cover`, generadas con `List<Widget>.generate`.
- `lib/screens/second.dart` — `Second`: textos y botón "Go back" con `Navigator.pop`.
- `lib/screens/third.dart` — `Third`: `TextButton.icon`, `ElevatedButton.icon`, `IconButton`, `OutlinedButton`, `TextButton` y botón "Go Back".
- `test/widget_test.dart` — tres widget tests: textos de Home, navegación a `/screen2` y volver, navegación a `/third` y volver.
- Los assets se declaran en `pubspec.yaml` (`assets/images/`). `pubspec.lock` está ignorado por git en este proyecto.

## Convenciones del código existente

- Una pantalla por archivo en `lib/screens/`; clases en `UpperCamelCase`, archivos en `snake_case`.
- Pantallas como `StatelessWidget` (solo `Prueba` usa `StatefulWidget`, por la plantilla del contador).
- `Scaffold` + `AppBar` con título de color `Color.fromARGB(255, 147, 4, 4)`.
- Navegación con rutas con nombre registradas en `MaterialApp.routes`; volver con `Navigator.pop(context)`.
- `const` siempre que sea posible; imports con `package:flutter_application_5/...`.
- Layout con lo ya usado: `Scaffold`, `Column`, `Row`, `Center`, `SizedBox`, `Padding`, `ListView`, `SingleChildScrollView`, `ClipRRect`, `Icon`, `Image`/`AssetImage`, y los botones de la pantalla `Third`.
- Los textos de los wireframes se respetan exactos (mayúsculas, tildes); la app mezcla textos en inglés (`Home`, `Second`) y en español (`Botón de Texto`) porque así lo pedían las pantallas.

## Comandos (los de la guía)

Ejecutar dentro de la carpeta del proyecto (`flutter_application_5/` o `Prueba/`):

```bash
flutter pub get        # tras cambiar pubspec.yaml o assets
flutter run            # ejecutar (también: -d linux, -d chrome)
flutter test           # widget tests
flutter analyze        # errores y warnings
dart format .          # formatear
flutter clean          # si algo se comporta raro
```

Cambios en `main`, `pubspec.yaml` o assets requieren hot restart (`R`) o reiniciar, no basta hot reload.

## Cómo trabajar aquí

- Al recrear un wireframe sigue el método de la sección 1 del `README.md`: estructura (`Scaffold`), bloques de arriba a abajo, esqueleto primero, estilos después, navegación al final.
- Usa solo widgets y técnicas que aparecen en `README.md` o en `flutter_application_5/`. Si el wireframe pide algo fuera de eso, dilo y propón la opción más simple dentro de lo ya visto.
- No metas dependencias nuevas en `pubspec.yaml` sin preguntar.
- Si agregas una pantalla: archivo nuevo en `lib/screens/`, ruta en `main.dart`, y un test en `test/widget_test.dart` siguiendo el patrón de los existentes.
- Antes de dar algo por terminado: `flutter analyze` y `flutter test` sin errores.
