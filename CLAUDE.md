# CLAUDE.md

Repositorio de estudio de Flutter para móvil. Al crear una app nueva o cualquier código Flutter, usa **solo lo que se ha visto**, que es el código de `Presentar/rutas_turisticas/lib/`: sus widgets, propiedades, navegación y forma de organizar el proyecto.

Esa app es un ejercicio. Sus pantallas, textos, colores y temática no se copian ni condicionan una app nueva: cada app define los suyos. Lo que se mantiene es el conjunto de herramientas.

Regla principal: si un widget, propiedad o técnica no aparece en esa app, no se ha visto. No lo uses, aunque sea mejor o más corto. Si lo pedido no se puede hacer con lo visto, dilo, propón la opción más simple dentro de lo visto y pregunta antes de salirte.

`flutter_application_5/`, `prueba1/` y el `README.md` de la raíz no son referencia.

## Lo visto

- **App:** `MaterialApp` con `debugShowCheckedModeBanner: false`, `title`, `theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: ...))`, `home` y `routes`.
- **Estructura:** `Scaffold` (`appBar`, `body`), `AppBar` (solo `title`, que puede ser un `Text` o una `Row`), `SingleChildScrollView`, `Container`, `Column`, `Row`, `Center`, `SizedBox`.
- **Listas horizontales:** `ListView` con `scrollDirection: Axis.horizontal` y `children` escritos a mano, dentro de un `SizedBox` de alto fijo.
- **Texto:** `Text` con `TextStyle` (`color`, `fontSize`, `fontWeight: FontWeight.bold`).
- **Iconos:** `Icon` con `Icons.*`, `size` y `color`.
- **Imágenes:** `Image.network` y `Image` con `AssetImage`, con `width`, `height` y `fit: BoxFit.cover`.
- **Espaciado y decoración:** `padding` de `Container` con `EdgeInsets.symmetric`; `BoxDecoration` solo con `color` y `borderRadius: BorderRadius.circular(...)`; separación con `SizedBox`.
- **Colores:** `Color.fromARGB(...)` y `Colors.*`.
- **Alineación:** `CrossAxisAlignment.start`; `MainAxisAlignment.spaceBetween`, `center` y `spaceEvenly`.
- **Botones:** `ElevatedButton`, `OutlinedButton`, `TextButton.icon` e `IconButton`. Un botón sin función lleva `onPressed: () {}`.
- **Zonas tocables:** `InkWell` con `onTap`.
- **Hover:** `ButtonStyle` con `overlayColor: WidgetStateProperty.resolveWith<Color?>(...)` y `WidgetState.hovered`.

## Navegación y transiciones

Solo la transición por defecto de Material; no hay animaciones ni transiciones personalizadas.

- **Rutas con nombre (lo normal):** registradas en `MaterialApp.routes` y abiertas con `Navigator.pushNamed(context, '/ruta')`.
- **Ruta directa:** `Navigator.push(context, MaterialPageRoute(builder: (context) => const Pantalla()))`.
- **Volver:** `Navigator.pop(context)`.

## Lo no visto

No lo introduzcas sin preguntar:

- `StatefulWidget`, `setState`, gestores de estado, `TextField` o formularios. Un buscador es un `Container` con texto, no un campo real.
- Clases de modelo, listas de datos, `List.generate`, `.map`, `ListView.builder`, argumentos entre rutas, funciones auxiliares o widgets propios reutilizables. Cada bloque se escribe completo, aunque se repita.
- `Padding`, `EdgeInsets.all`, `EdgeInsets.only`, `Expanded`, `Flexible`, `Spacer`, `Stack`, `Wrap`, `GridView`, `Card`, `ListTile`, `Divider`, `Switch`, `ClipRRect`, `BoxShadow`, `Border`, `GestureDetector`.
- `AppBar` con `actions` o `leading`, `BottomNavigationBar`, `Drawer`, `FloatingActionButton`.
- `TextButton` sin icono y `ElevatedButton.icon`.
- Animaciones, `PageRouteBuilder`, `Hero`, `pushReplacement`, `pushNamedAndRemoveUntil`.
- Backend, HTTP, base de datos o paquetes nuevos. En `pubspec.yaml` solo van `flutter` y `cupertino_icons`, más `flutter_test` y `flutter_lints` en desarrollo.

## Organización del proyecto

- `lib/main.dart` con `main()`, `MyApp` (`StatelessWidget`), los imports de las pantallas y las rutas.
- `lib/screens/` con una pantalla por archivo.
- Imágenes locales en `assets/`, declaradas archivo por archivo en `pubspec.yaml`.
- Sin carpeta `test/`.

## Convenciones

- Pantallas siempre `StatelessWidget` con `const Nombre({super.key})`; clases en `UpperCamelCase`; archivos en `snake_case`.
- Imports relativos (`screens/home.dart`, `detalle.dart`), no `package:...`.
- `const` siempre que sea posible.
- Comentarios cortos que nombran cada bloque (`// Galeria horizontal`).
- Datos fijos escritos en el propio widget.

Esqueleto de una pantalla:

```dart
import 'package:flutter/material.dart';

class Nueva extends StatelessWidget {
  const Nueva({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Título'),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Bloques de arriba a abajo
            ],
          ),
        ),
      ),
    );
  }
}
```

Si la pantalla empieza con una imagen de ancho completo, la imagen va directa en la `Column` y el resto dentro de un `Container` con `padding`.

## Cómo trabajar aquí

- Antes de escribir algo, busca en `Presentar/rutas_turisticas/lib/` cómo se resolvió un bloque parecido y usa la misma técnica.
- Al agregar una pantalla: archivo nuevo en `lib/screens/`, import y ruta en `lib/main.dart`, un acceso desde otra pantalla y un botón para volver.
- Antes de dar algo por terminado: `flutter analyze` sin errores y `dart format .`.

## Comandos

Ejecutar dentro de la carpeta de la app:

```bash
flutter pub get        # tras cambiar pubspec.yaml o assets
flutter run            # ejecutar (también: -d chrome, -d linux)
flutter analyze        # errores y warnings
dart format .          # formatear
flutter clean          # si algo se comporta raro
```

Cambios en `main`, `pubspec.yaml` o assets requieren hot restart (`R`) o reiniciar; no basta hot reload.
