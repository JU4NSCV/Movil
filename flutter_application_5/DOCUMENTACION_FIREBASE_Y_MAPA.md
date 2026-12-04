# Firebase, lugares y mapa en `flutter_application_5`

Resumen de todo lo que se agregó a la app, con el código y el archivo donde está.

## Índice

1. [Dependencias](#1-dependencias)
2. [Inicializar Firebase](#2-inicializar-firebase)
3. [Estructura de los datos en Firestore](#3-estructura-de-los-datos-en-firestore)
4. [Servicio de Firestore](#4-servicio-de-firestore)
5. [Rutas y acceso desde el home](#5-rutas-y-acceso-desde-el-home)
6. [Página de lista (tarjetas)](#6-página-de-lista-tarjetas)
7. [Mapa con OpenStreetMap](#7-mapa-con-openstreetmap)
8. [Me gusta](#8-me-gusta)
9. [Páginas de agregar y editar](#9-páginas-de-agregar-y-editar)
10. [Permiso de internet en Android](#10-permiso-de-internet-en-android)
11. [Datos corregidos en Firebase](#11-datos-corregidos-en-firebase)
12. [Cómo ejecutarla](#12-cómo-ejecutarla)

---

## 1. Dependencias

Archivo: [`pubspec.yaml`](pubspec.yaml)

```yaml
dependencies:
  firebase_core: ^5.1.0      # conexión con Firebase
  cloud_firestore: ^7.1.0    # base de datos Firestore
  flutter_map: ^8.3.2        # mapa (OpenStreetMap), gratis y sin API key
  latlong2: ^0.10.1          # tipo LatLng que usa flutter_map
```

`google_maps_flutter` se probó y se quitó: exigía API key y cuenta de facturación.

Archivos generados por FlutterFire (no se editan a mano):
[`lib/firebase_options.dart`](lib/firebase_options.dart), [`firebase.json`](firebase.json) y
`android/app/google-services.json`.

---

## 2. Inicializar Firebase

Archivo: [`lib/main.dart`](lib/main.dart:16)

```dart
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const MyApp());
}
```

- `main` pasó a ser `async` y espera a Firebase antes de dibujar la app.
- Si Firebase no está configurado para la plataforma (Linux de escritorio), lanza
  `UnsupportedError` y la ventana queda vacía.

Archivo: [`lib/firebase_options.dart`](lib/firebase_options.dart) — se quitó un fragmento de
documentación pegado al final que rompía la compilación.

---

## 3. Estructura de los datos en Firestore

Colección `lugares`, un documento por lugar:

| Campo | Tipo | Uso |
|---|---|---|
| `nombre` | texto | título de la tarjeta |
| `img` | texto (URL) | imagen de la tarjeta |
| `descripcion` | texto | descripción |
| `categoria` | lista de textos | etiquetas de color |
| `me-gusta` | número entero | contador del corazón |
| `lat` | número decimal | latitud del mapa |
| `long` | número decimal | longitud del mapa |

---

## 4. Servicio de Firestore

Archivo: [`lib/services/firebase_service.dart`](lib/services/firebase_service.dart)

### Leer lugares — [`getLugares`](lib/services/firebase_service.dart:5)

```dart
Future<List> getLugares() async {
  List lugares = [];
  QuerySnapshot queruLugares = await db.collection('lugares').get();
  for (var element in queruLugares.docs) {
    final Map<String, dynamic> data = element.data() as Map<String, dynamic>;
    // categoria es una lista de textos; si falta o es un solo texto se adapta
    final categoriaCruda = data['categoria'];
    final List<String> categorias = categoriaCruda is List
        ? categoriaCruda.map((c) => '$c').toList()
        : (categoriaCruda is String && categoriaCruda.isNotEmpty)
            ? [categoriaCruda]
            : [];
    final lugar = {
      "nombre": data['nombre'] ?? '',
      "img": data['img'] ?? '',
      "descripcion": data['descripcion'] ?? '',
      "categoria": categorias,
      "me-gusta": (data['me-gusta'] as num?)?.toInt() ?? 0,
      "lat": data['lat'],
      "long": data['long'],
      "uid": element.id,
    };
    lugares.add(lugar);
  }
  return lugares;
}
```

Si un documento no tiene `categoria` o `me-gusta`, se usan valores por defecto (`[]` y `0`).

### Agregar — [`addLugar`](lib/services/firebase_service.dart:33)

```dart
Future<void> addLugar(String name, String img, String desc,
    List<String> categoria, double? lat, double? long) async {
  await db.collection("lugares").add({
    "nombre": name,
    "img": img,
    "descripcion": desc,
    "categoria": categoria,
    "me-gusta": 0,
    if (lat != null) "lat": lat,
    if (long != null) "long": long,
  });
}
```

### Editar — [`updateLugar`](lib/services/firebase_service.dart:53)

```dart
// update (no set) para conservar lat, long y me-gusta del documento
await db.collection("lugares").doc(uid).update({
  "nombre": nname,
  "img": nimg,
  "descripcion": ndesc,
  "categoria": ncategoria,
  if (nlat != null) "lat": nlat,
  if (nlong != null) "long": nlong,
});
```

Se usa `update` y no `set` porque `set` reemplaza todo el documento y habría borrado `lat`,
`long` y `me-gusta` al editar.

### Me gusta — [`likeLugar`](lib/services/firebase_service.dart:73)

```dart
Future<void> likeLugar(String uid) async {
  await db.collection("lugares").doc(uid).update({
    "me-gusta": FieldValue.increment(1),
  });
}
```

`FieldValue.increment(1)` suma en el servidor, así que dos personas que den me gusta a la vez no
se pisan.

### Eliminar — [`deleteLugar`](lib/services/firebase_service.dart:79)

```dart
Future<void> deleteLugar(String uid) async {
  await db.collection("lugares").doc(uid).delete();
}
```

---

## 5. Rutas y acceso desde el home

Archivo: [`lib/main.dart`](lib/main.dart:45)

```dart
import 'pages/list_lugares.dart';
import 'pages/add_lugares.dart';
import 'pages/edit_lugares.dart';

// dentro de MaterialApp.routes:
'/lugares': (context) => const ListLugares(),
'/add': (context) => const AddLugar(),
'/edit': (context) => const EditLugar(),
```

Archivo: [`lib/screens/home_screen.dart`](lib/screens/home_screen.dart:115) — nueva entrada en el menú.

```dart
ListTile(
  leading: const Icon(Icons.cloud, color: Color.fromARGB(255, 176, 86, 58)),
  title: const Text('Lugares de Colombia (Firebase)'),
  trailing: const Icon(Icons.chevron_right_rounded,
      color: Color.fromARGB(255, 190, 165, 150)),
  onTap: () {
    Navigator.pushNamed(context, '/lugares');
  },
),
```

Flujo: Splash → HomeScreen → `/lugares` → `/add` o `/edit` (al volver, la lista se recarga).

---

## 6. Página de lista (tarjetas)

Archivo: [`lib/pages/list_lugares.dart`](lib/pages/list_lugares.dart)

Es la página que muestra todos los datos de Firebase.

**Carga y recarga** — [líneas 13-21](lib/pages/list_lugares.dart:13)

```dart
// Futuro que trae los lugares de Firestore; se recrea para refrescar
late Future<List> _lugares = getLugares();

void _recargar() {
  setState(() {
    _lugares = getLugares();
  });
}
```

**Estados de la pantalla** — [líneas 129-151](lib/pages/list_lugares.dart:129): un `FutureBuilder`
muestra error (con botón *Reintentar*), cargando, lista vacía o los datos. Arrastrar la lista hacia
abajo también recarga (`RefreshIndicator`).

**Botón flotante Agregar** — [línea 122](lib/pages/list_lugares.dart:122)

```dart
floatingActionButton: FloatingActionButton.extended(
  onPressed: _agregar,
  backgroundColor: const Color.fromARGB(255, 176, 86, 58),
  foregroundColor: Colors.white,
  icon: const Icon(Icons.add_location_alt),
  label: const Text('Agregar'),
),
```

**Encabezado con el total** — [líneas 160-195](lib/pages/list_lugares.dart:160): "N lugares guardados".

**Tarjeta de cada lugar** — [desde la línea 196](lib/pages/list_lugares.dart:196)

De arriba abajo: imagen (`Image.network` con indicador de carga e ícono si falla), nombre,
descripción, **categorías**, **mapa**, y fila con **corazón + Editar + Eliminar**.

**Categorías como etiquetas** — [líneas 267-302](lib/pages/list_lugares.dart:267)

```dart
if ((lugar['categoria'] as List).isNotEmpty) ...[
  const SizedBox(height: 12),
  Wrap(
    spacing: 8,
    runSpacing: 8,
    children: [
      for (final categoria in lugar['categoria'] as List)
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
          decoration: BoxDecoration(
            color: const Color.fromARGB(255, 176, 86, 58),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text('$categoria',
              style: const TextStyle(
                  color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
        ),
    ],
  ),
],
```

**Eliminar con confirmación** — [`_confirmarEliminar`](lib/pages/list_lugares.dart:23): muestra un
`AlertDialog`; si aceptas, llama a `deleteLugar`, recarga la lista y muestra un `SnackBar`.

**Editar** — [`_editar`](lib/pages/list_lugares.dart:55): abre `/edit` pasando los datos del lugar
como argumentos (`nombre`, `img`, `descripcion`, `categoria`, `lat`, `long`, `uid`) y recarga al volver.

---

## 7. Mapa con OpenStreetMap

Archivo: [`lib/pages/list_lugares.dart`](lib/pages/list_lugares.dart:306)

Imports ([líneas 2-3](lib/pages/list_lugares.dart:2)):

```dart
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
```

**Validación de coordenadas** — [`_coordenadasValidas`](lib/pages/list_lugares.dart:73)

```dart
// La latitud va de -90 a 90 y la longitud de -180 a 180
bool _coordenadasValidas(Map lugar) {
  final lat = lugar['lat'];
  final long = lugar['long'];
  return lat is num &&
      long is num &&
      lat >= -90 &&
      lat <= 90 &&
      long >= -180 &&
      long <= 180;
}
```

**Mapa dentro de la tarjeta** — [líneas 306-395](lib/pages/list_lugares.dart:306)

```dart
Container(
  height: 180,
  margin: const EdgeInsets.fromLTRB(16, 12, 16, 0),
  decoration: BoxDecoration(
    color: const Color.fromARGB(255, 236, 226, 213),
    borderRadius: BorderRadius.circular(12),
  ),
  clipBehavior: Clip.antiAlias,
  child: _coordenadasValidas(lugar)
      ? FlutterMap(
          key: ValueKey(lugar['uid']),
          options: MapOptions(
            initialCenter: LatLng(
              (lugar['lat'] as num).toDouble(),
              (lugar['long'] as num).toDouble(),
            ),
            initialZoom: 15,
            // Solo zoom con pellizco o doble toque:
            // arrastrar queda libre para deslizar la lista
            interactionOptions: const InteractionOptions(
              flags: InteractiveFlag.pinchZoom | InteractiveFlag.doubleTapZoom,
            ),
          ),
          children: [
            // Mosaicos de OpenStreetMap
            TileLayer(
              urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
              userAgentPackageName: 'com.example.flutter_application_5',
            ),
            // Marcador del lugar
            MarkerLayer(
              markers: [
                Marker(
                  point: LatLng(
                    (lugar['lat'] as num).toDouble(),
                    (lugar['long'] as num).toDouble(),
                  ),
                  width: 40,
                  height: 40,
                  child: const Icon(Icons.location_on,
                      color: Color.fromARGB(255, 176, 86, 58), size: 40),
                ),
              ],
            ),
            // Créditos obligatorios de OpenStreetMap
            const SimpleAttributionWidget(source: Text('© OpenStreetMap')),
          ],
        )
      : const Center(/* ícono location_off + 'Ubicación no disponible' */),
),
```

- `lat` es la latitud y `long` la longitud del documento de Firebase.
- Si las coordenadas faltan o están fuera de rango, se muestra "Ubicación no disponible".
- No necesita API key ni facturación. Los mosaicos de OpenStreetMap piden identificar la app
  (`userAgentPackageName`) y mostrar el crédito (`SimpleAttributionWidget`).

---

## 8. Me gusta

Archivo: [`lib/pages/list_lugares.dart`](lib/pages/list_lugares.dart)

**Lógica** — [`_darMeGusta`](lib/pages/list_lugares.dart:85)

```dart
// Suma un me gusta: se ve al instante y se guarda en Firebase
Future<void> _darMeGusta(Map lugar) async {
  setState(() {
    lugar['me-gusta'] = (lugar['me-gusta'] as int) + 1;
  });
  try {
    await likeLugar(lugar['uid']);
  } catch (e) {
    if (!mounted) return;
    setState(() {
      lugar['me-gusta'] = (lugar['me-gusta'] as int) - 1;
    });
    ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo guardar el me gusta: $e')));
  }
}
```

El número sube al instante en pantalla y luego se guarda con `likeLugar`. Si falla el guardado, se
revierte y sale un aviso.

**Interfaz** — [líneas 401-417](lib/pages/list_lugares.dart:401): corazón a la izquierda y el
número de me gusta a su lado.

```dart
IconButton(
  onPressed: () => _darMeGusta(lugar),
  icon: const Icon(Icons.favorite, color: Color.fromARGB(255, 200, 50, 70)),
),
Text('${lugar['me-gusta']}',
    style: const TextStyle(
        color: Color.fromARGB(255, 62, 43, 35),
        fontSize: 16,
        fontWeight: FontWeight.bold)),
```

No hay límite de toques por persona.

---

## 9. Páginas de agregar y editar

Archivos: [`lib/pages/add_lugares.dart`](lib/pages/add_lugares.dart) y
[`lib/pages/edit_lugares.dart`](lib/pages/edit_lugares.dart)

Campos de ambas: **Nombre, URL de la imagen, Descripción, Categorías (separadas por coma),
Latitud y Longitud**.

**Convertir y validar coordenadas** — [`_coordenada`](lib/pages/add_lugares.dart:21) (en editar:
[línea 39](lib/pages/edit_lugares.dart:39))

```dart
// Convierte el texto en número; vacío es null y fuera de rango es un error
double? _coordenada(String texto, double limite) {
  final t = texto.trim().replaceAll(',', '.');
  if (t.isEmpty) return null;
  final valor = double.tryParse(t);
  if (valor == null || valor < -limite || valor > limite) {
    throw const FormatException('Coordenada inválida');
  }
  return valor;
}
```

**Guardar** — [`_guardar`](lib/pages/add_lugares.dart:42) (en editar:
[`_actualizar`](lib/pages/edit_lugares.dart:60)): valida el nombre y las coordenadas
(`_coordenada(latController.text, 90)` y `_coordenada(longController.text, 180)`), desactiva el
botón mientras guarda y, si algo falla, muestra el error en un `SnackBar`.

**Categorías**: el texto "Aventura, Restaurante" se convierte en lista:

```dart
catController.text
    .split(',')
    .map((c) => c.trim())
    .where((c) => c.isNotEmpty)
    .toList(),
```

**Corrección en editar** — [`didChangeDependencies`](lib/pages/edit_lugares.dart:24): los datos se
cargan una sola vez. Antes se asignaban dentro de `build`, y cada reconstrucción de pantalla
(por ejemplo al abrir el teclado) pisaba lo que el usuario estaba escribiendo.

```dart
@override
void didChangeDependencies() {
  super.didChangeDependencies();
  if (_cargado) return;
  arguments = ModalRoute.of(context)!.settings.arguments as Map;
  nameController.text = '${arguments['nombre']}';
  imgController.text = '${arguments['img']}';
  descController.text = '${arguments['descripcion']}';
  catController.text = (arguments['categoria'] as List).join(', ');
  latController.text = arguments['lat'] == null ? '' : '${arguments['lat']}';
  longController.text = arguments['long'] == null ? '' : '${arguments['long']}';
  _cargado = true;
}
```

Los controladores se liberan en `dispose()`. En editar, si dejas latitud y longitud vacías se
conservan los valores que ya había.

---

## 10. Permiso de internet en Android

Archivo: [`android/app/src/main/AndroidManifest.xml`](android/app/src/main/AndroidManifest.xml:3)

```xml
<!-- Internet: Firebase, imágenes de red y mosaicos del mapa (necesario en release) -->
<uses-permission android:name="android.permission.INTERNET"/>
```

Sin este permiso, Firebase, las imágenes y el mapa fallan en la versión de release.

---

## 11. Datos corregidos en Firebase

Los `lat`/`long` originales eran imposibles (latitud 100.11 y 1011.1; el máximo es 90). Se
actualizaron solo esos dos campos en los 3 documentos (los demás campos quedaron intactos):

| Lugar | lat | long | Precisión |
|---|---|---|---|
| Museo Puerta de la Ciudad de Loja | -3.9895469 | -79.2041424 | encontrado por nombre |
| Parque de los Venados | -3.9716400 | -79.2039884 | aproximado (punto de Jipiro) |
| Restarurant Mama Loja | -3.9964920 | -79.2009194 | aproximado (Catedral de Loja) |

Para afinar los aproximados, usa la pantalla de editar con las coordenadas reales (en Google Maps o
OpenStreetMap, clic derecho sobre el punto).

---

## 12. Cómo ejecutarla

Firebase **no funciona en Linux de escritorio**. Plataformas válidas: web, Android e iOS.

```bash
# Web, abierto en el navegador (sirve aunque no haya Chrome instalado)
flutter run -d web-server --web-port 8765 --web-hostname localhost
# luego abrir http://localhost:8765

# Antes de entregar
flutter analyze
dart format .
```

Los cambios de `main`, `pubspec.yaml` o `assets` requieren reiniciar la app (`R`); no basta con
hot reload.

Reglas de Firestore: la colección `lugares` debe permitir lectura y escritura para que la app
funcione. Las reglas abiertas sirven para el ejercicio, pero no son seguras para producción.
