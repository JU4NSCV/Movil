# Movil — Guía de estudio: recrear un wireframe en Flutter

## Contenido del repositorio

| Carpeta | Qué es |
|---|---|
| `flutter_application_5/` | App Flutter de práctica con tres pantallas (`Home`, `Second`, `Third`), rutas con nombre y una imagen en `assets/`. Es el proyecto sobre el que se basa esta guía. |
| `Prueba/` | Proyecto Flutter nuevo con la plantilla del contador, sin modificar. |

---

# Guía de estudio

Prueba: el tutor entrega un wireframe y hay que reproducirlo en Flutter.
Esta guía usa como base lo que ya está en el proyecto (`home.dart`, `second.dart`, `third.dart`, `main.dart`) y añade lo que suele pedirse en este tipo de prueba.

---

## 1. Método para atacar cualquier wireframe (hazlo siempre en este orden)

1. **Mira el wireframe completo 1 minuto sin escribir código.** ¿Cuántas pantallas hay? ¿Hay flechas de navegación entre ellas?
2. **Identifica la estructura de pantalla**: ¿tiene AppBar? ¿BottomNavigationBar? ¿Drawer? ¿Botón flotante? → eso define el `Scaffold`.
3. **Divide el cuerpo en bloques de arriba hacia abajo.** Cada bloque horizontal suele ser un hijo de un `Column`.
4. **Dentro de cada bloque**, decide: ¿elementos en fila (`Row`)? ¿en rejilla (`GridView`)? ¿apilados/superpuestos (`Stack`)? ¿lista (`ListView`)?
5. **Escribe primero el esqueleto** con textos y cajas vacías, y **luego** pule colores, tamaños y espacios.
6. **Compara con el wireframe** al final: textos exactos, orden, alineaciones, iconos, botones.
7. **Navegación al final**, cuando todas las pantallas se ven bien.

> Regla de oro: pantalla → `Scaffold`; vertical → `Column`; horizontal → `Row`; superpuesto → `Stack`; mucho contenido → `ListView` / `SingleChildScrollView`.

---

## 2. Estructura mínima de una app (memorízala)

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Home(),
      routes: {
        '/home': (context) => const Home(),
        '/screen2': (context) => const Second(),
      },
    );
  }
}
```

Cada pantalla es un `StatelessWidget` (o `StatefulWidget` si cambia algo en pantalla):

```dart
class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Home')),
      body: const Center(child: Text('Hola')),
    );
  }
}
```

**Checklist de imports**: `package:flutter/material.dart` siempre; y el import de cada pantalla en `main.dart` (`package:<nombre_proyecto>/screens/home.dart`).

---

## 3. Mapa rápido: elemento del wireframe → widget

| Lo que ves en el wireframe | Widget de Flutter |
|---|---|
| Barra superior con título | `AppBar(title: Text(...))` |
| Texto | `Text('...', style: TextStyle(...))` |
| Rectángulo con X (imagen) | `Image.asset(...)` / `Image.network(...)` / `AssetImage` |
| Círculo (avatar) | `CircleAvatar(radius: ..., backgroundImage: ...)` |
| Botón relleno | `ElevatedButton` |
| Botón con borde | `OutlinedButton` |
| Botón solo texto | `TextButton` |
| Botón con icono + texto | `ElevatedButton.icon` / `OutlinedButton.icon` / `TextButton.icon` |
| Botón solo icono | `IconButton` |
| Botón circular flotante (+) | `FloatingActionButton` |
| Caja de texto / input | `TextField` (con `InputDecoration`) |
| Tarjeta | `Card` |
| Filas de lista (icono + título + subtítulo) | `ListTile` dentro de `ListView` |
| Rejilla de cuadros | `GridView.count` / `GridView.builder` |
| Barra inferior con pestañas | `BottomNavigationBar` |
| Menú lateral (hamburguesa) | `Drawer` |
| Separador / línea | `Divider` |
| Espacio entre cosas | `SizedBox(height: 20)` / `Padding` |
| Interruptor / check | `Switch` / `Checkbox` |
| Cosas superpuestas | `Stack` + `Positioned` |
| Contenedor con color/borde/sombra | `Container` + `BoxDecoration` |
| Scroll horizontal | `ListView(scrollDirection: Axis.horizontal)` |

---

## 4. Layout: Column, Row y alineación

### Column y Row

```dart
Column(
  mainAxisAlignment: MainAxisAlignment.center,   // eje principal (vertical en Column)
  crossAxisAlignment: CrossAxisAlignment.start,  // eje cruzado (horizontal en Column)
  children: [ ... ],
)
```

| | Column | Row |
|---|---|---|
| Eje principal | vertical | horizontal |
| Eje cruzado | horizontal | vertical |

**Valores de `mainAxisAlignment`**: `start`, `center`, `end`, `spaceBetween`, `spaceAround`, `spaceEvenly`.
**Valores de `crossAxisAlignment`**: `start`, `center`, `end`, `stretch`.

Ejemplo del proyecto: tres iconos centrados en fila:

```dart
const Row(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Icon(Icons.home, size: 40, color: Colors.blue),
    SizedBox(width: 10),
    Icon(Icons.settings, size: 40, color: Colors.green),
    SizedBox(width: 10),
    Icon(Icons.person, size: 40, color: Colors.orange),
  ],
),
```

### Expanded / Flexible (repartir espacio)

```dart
Row(
  children: [
    Expanded(flex: 2, child: Container(color: Colors.red)),   // 2/3 del ancho
    Expanded(flex: 1, child: Container(color: Colors.blue)),  // 1/3 del ancho
  ],
)
```

- `Expanded` dentro de `Row`/`Column` ocupa el espacio sobrante.
- `flex` define la proporción.

### Center, Align, Padding, SizedBox, Container

```dart
Center(child: Text('Centrado'))
Align(alignment: Alignment.topRight, child: Text('Arriba derecha'))
Padding(padding: const EdgeInsets.all(16), child: Text('Con margen interno'))
SizedBox(width: 300, height: 200, child: ...)   // tamaño fijo
SizedBox(height: 20)                            // espacio vacío
```

`EdgeInsets`:

```dart
EdgeInsets.all(16)
EdgeInsets.symmetric(horizontal: 16, vertical: 8)
EdgeInsets.only(left: 8, bottom: 12)
EdgeInsets.fromLTRB(8, 4, 8, 4)
```

### Container (el "div" de Flutter)

```dart
Container(
  width: 150,
  height: 80,
  margin: const EdgeInsets.all(8),      // espacio EXTERIOR
  padding: const EdgeInsets.all(12),    // espacio INTERIOR
  decoration: BoxDecoration(
    color: Colors.amber,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.black, width: 2),
    boxShadow: const [BoxShadow(blurRadius: 6, color: Colors.black26)],
  ),
  child: const Text('Caja'),
)
```

> ⚠️ Si usas `decoration`, el `color` va **dentro** de `BoxDecoration`, no directo en el `Container`. Poner ambos da error.

### Stack (superponer)

```dart
Stack(
  alignment: Alignment.center,
  children: [
    Image.asset('assets/images/foto.webp'),
    Positioned(
      bottom: 12,
      right: 12,
      child: Text('Texto encima', style: TextStyle(color: Colors.white)),
    ),
  ],
)
```

---

## 5. Scroll (clave: evitar el error "overflowed by X pixels")

Si el contenido no cabe en pantalla, envuélvelo en scroll.

**Opción A — contenido corto y fijo**: `SingleChildScrollView` + `Column` (así está `home.dart`):

```dart
body: Center(
  child: SingleChildScrollView(
    child: Column(children: [ ... ]),
  ),
),
```

**Opción B — lista larga**: `ListView` (scroll incluido).

```dart
ListView(
  padding: const EdgeInsets.all(16),
  children: [ ... ],
)
```

**Opción C — lista con muchos elementos repetidos**: `ListView.builder`.

```dart
ListView.builder(
  itemCount: 20,
  itemBuilder: (context, index) => ListTile(
    leading: const Icon(Icons.person),
    title: Text('Persona $index'),
    subtitle: const Text('Descripción'),
    trailing: const Icon(Icons.chevron_right),
  ),
)
```

**Scroll horizontal** (carrusel). Tiene que tener **altura fija** (`SizedBox`) porque un `ListView` horizontal dentro de una `Column` no sabe su alto:

```dart
SizedBox(
  height: 200,
  child: ListView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.symmetric(horizontal: 16),
    children: horizontalImages,
  ),
),
```

**Rejilla**:

```dart
GridView.count(
  crossAxisCount: 2,         // columnas
  crossAxisSpacing: 8,
  mainAxisSpacing: 8,
  padding: const EdgeInsets.all(8),
  children: List.generate(6, (i) => Container(color: Colors.teal, child: Center(child: Text('$i')))),
)
```

**Errores típicos de scroll**
- `ListView`/`GridView` dentro de `Column` sin límite → error "Vertical viewport was given unbounded height". Solución: envolver en `Expanded` o `SizedBox(height: ...)`, o usar `shrinkWrap: true` + `physics: NeverScrollableScrollPhysics()`.
- `Column` que se pasa de la pantalla → franja amarilla/negra "BOTTOM OVERFLOWED". Solución: `SingleChildScrollView`.

---

## 6. Texto, iconos y colores

```dart
const Text(
  'Welcome to the Home Screen!',
  style: TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.bold,
    color: Colors.black87,
    fontStyle: FontStyle.italic,
  ),
  textAlign: TextAlign.center,
)
```

Iconos:

```dart
Icon(Icons.favorite, size: 40, color: Colors.red)
```

Colores:

```dart
Colors.blue
Colors.blue.shade200
Color.fromARGB(255, 147, 4, 4)   // el rojo oscuro del AppBar del proyecto
Color(0xFF9C27B0)                // hex: 0xFF + RRGGBB
```

Título del AppBar con color propio (como en el proyecto):

```dart
AppBar(
  title: const Text('Home', style: TextStyle(color: Color.fromARGB(255, 147, 4, 4))),
  backgroundColor: Colors.amber,   // fondo
  centerTitle: true,               // centrar título
)
```

---

## 7. Imágenes

### Declarar los assets en `pubspec.yaml` (¡si lo olvidas la imagen no carga!)

```yaml
flutter:
  uses-material-design: true
  assets:
    - assets/images/
```

La indentación importa (2 espacios). Después de editar `pubspec.yaml`: **`flutter pub get`** y reiniciar la app (no basta hot reload).

### Cargar imagen

```dart
Image.asset('assets/images/foto.webp', fit: BoxFit.cover, width: 200, height: 120)
Image.network('https://ejemplo.com/foto.jpg')
const Image(image: AssetImage('assets/images/foto.webp'))   // forma usada en el proyecto
```

En el proyecto la ruta larga se guardó en una constante (`assets.dart`) para no repetirla:

```dart
const kTurismoImage = 'assets/images/....webp';
```

### `BoxFit`
- `cover`: llena el espacio recortando lo que sobre (el más usado).
- `contain`: se ve entera, puede dejar huecos.
- `fill`: deforma para llenar.
- `fitWidth` / `fitHeight`.

### Bordes redondeados en imagen

```dart
ClipRRect(
  borderRadius: BorderRadius.circular(12),
  child: SizedBox(
    width: 112,
    height: 200,
    child: Image(image: AssetImage(kTurismoImage), fit: BoxFit.cover),
  ),
)
```

### Avatar circular

```dart
const CircleAvatar(
  radius: 40,
  backgroundImage: AssetImage(kTurismoImage),
)
```

---

## 8. Botones (resumen de `third.dart`)

```dart
TextButton.icon(onPressed: () {}, icon: const Icon(Icons.add), label: const Text('Botón de Texto')),
ElevatedButton.icon(onPressed: () {}, icon: const Icon(Icons.add), label: const Text('Botón Elevado')),
IconButton(icon: const Icon(Icons.favorite), onPressed: () {}),
OutlinedButton(onPressed: () {}, child: const Text('Botón Outlined')),
TextButton(onPressed: () {}, child: const Text('Botón de Texto')),
```

- `onPressed: null` → botón **deshabilitado** (gris), como el "Click Me" de `home.dart`.
- `onPressed: () {}` → botón activo sin acción.
- `onPressed` es obligatorio en todos.

Personalizar un botón:

```dart
ElevatedButton(
  onPressed: () {},
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.red,
    foregroundColor: Colors.white,
    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
  ),
  child: const Text('Rojo'),
)
```

Botón de ancho completo:

```dart
SizedBox(
  width: double.infinity,
  child: ElevatedButton(onPressed: () {}, child: const Text('Entrar')),
)
```

Botón flotante:

```dart
Scaffold(
  floatingActionButton: FloatingActionButton(
    onPressed: () {},
    child: const Icon(Icons.add),
  ),
)
```

---

## 9. Navegación entre pantallas

### Por rutas con nombre (lo que usa el proyecto)

1. Registrar en `MaterialApp`:

```dart
routes: {
  '/home': (context) => const Home(),
  '/screen2': (context) => const Second(),
  '/third': (context) => const Third(),
},
```

2. Ir a otra pantalla:

```dart
Navigator.pushNamed(context, '/screen2');
```

3. Volver:

```dart
Navigator.pop(context);
```

### Sin rutas con nombre

```dart
Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => const Second()),
);
```

### Otras variantes
- `Navigator.pushReplacementNamed(context, '/home')` → reemplaza (no se puede volver atrás).
- `Navigator.pushNamedAndRemoveUntil(context, '/home', (route) => false)` → limpia el historial.
- Pasar datos: `Navigator.pushNamed(context, '/screen2', arguments: 'hola')` y leer con `ModalRoute.of(context)!.settings.arguments`.
- Pasar datos por constructor: `Second(nombre: 'Ana')` (más simple y recomendado).

**Recuerda**: el AppBar pone solo la flecha "atrás" cuando llegas con `push`.

---

## 10. Componentes que suelen aparecer en wireframes

### Card + ListTile

```dart
Card(
  elevation: 4,
  margin: const EdgeInsets.all(12),
  child: ListTile(
    leading: const Icon(Icons.location_on),
    title: const Text('Playa'),
    subtitle: const Text('Descripción corta'),
    trailing: const Icon(Icons.chevron_right),
    onTap: () {},
  ),
)
```

### Campo de texto

```dart
const TextField(
  decoration: InputDecoration(
    labelText: 'Correo',
    hintText: 'tu@correo.com',
    prefixIcon: Icon(Icons.email),
    border: OutlineInputBorder(),
  ),
)
```

Contraseña: `obscureText: true`. Teclado de email: `keyboardType: TextInputType.emailAddress`.
Para leer lo escrito: `final controller = TextEditingController();` y `controller: controller` (requiere `StatefulWidget`).

### BottomNavigationBar

```dart
Scaffold(
  bottomNavigationBar: BottomNavigationBar(
    items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
      BottomNavigationBarItem(icon: Icon(Icons.search), label: 'Buscar'),
      BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
    ],
  ),
)
```

Para que cambie de pestaña necesita `StatefulWidget`, `currentIndex` y `onTap: (i) => setState(() => _index = i)`.

### Drawer (menú lateral)

```dart
Scaffold(
  appBar: AppBar(title: const Text('Menú')),
  drawer: Drawer(
    child: ListView(
      children: const [
        DrawerHeader(child: Text('Mi App')),
        ListTile(leading: Icon(Icons.home), title: Text('Inicio')),
        ListTile(leading: Icon(Icons.settings), title: Text('Ajustes')),
      ],
    ),
  ),
)
```

### Divider, Switch, Checkbox
```dart
const Divider()
Switch(value: true, onChanged: (v) {})
Checkbox(value: false, onChanged: (v) {})
```

---

## 11. StatelessWidget vs StatefulWidget

- **Stateless**: la pantalla no cambia por sí sola (lo que se usa en todo el proyecto).
- **Stateful**: algo cambia en pantalla (contador, pestaña seleccionada, switch, texto escrito).

```dart
class Counter extends StatefulWidget {
  const Counter({super.key});

  @override
  State<Counter> createState() => _CounterState();
}

class _CounterState extends State<Counter> {
  int _count = 0;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () => setState(() => _count++),
      child: Text('Pulsado $_count veces'),
    );
  }
}
```

Si el wireframe no muestra interacción que cambie datos, usa Stateless y no te compliques.

---

## 12. Buenas prácticas que se notan en la calificación

- Usa **`const`** donde puedas (el linter lo pide y el proyecto lo hace).
- **No repitas código**: para elementos repetidos usa `List<Widget>.generate(n, (i) => ...)` (como `verticalImages` en `home.dart`) o `ListView.builder`.
- Constantes para rutas de imágenes (`assets.dart`).
- Una pantalla por archivo en `lib/screens/`.
- Nombres de clase en `UpperCamelCase`, archivos en `snake_case`.
- Respeta los **textos exactos** del wireframe (mayúsculas, tildes, signos).
- Respeta el **orden** y la **alineación** (izquierda/centro/derecha) y los **espacios** relativos entre bloques.
- Mantén el código formateado: `dart format .`

---

## 13. Errores frecuentes y cómo resolverlos

| Error | Causa | Solución |
|---|---|---|
| `BOTTOM OVERFLOWED BY X PIXELS` | Contenido más grande que la pantalla | `SingleChildScrollView` o `ListView` |
| `Vertical viewport was given unbounded height` | `ListView` dentro de `Column` | `Expanded` o `SizedBox(height: ...)` |
| La imagen no se ve / `Unable to load asset` | Asset sin declarar o ruta mal | Revisar `pubspec.yaml`, `flutter pub get`, reiniciar app |
| `Could not find a generator for route` | Ruta no registrada | Añadirla en `routes` de `MaterialApp` |
| `Navigator operation requested with a context that does not include a Navigator` | `context` equivocado | Usar el `context` del `build` de una pantalla bajo `MaterialApp` |
| `Both Container.color and Container.decoration` | Color y decoration a la vez | Mover el color dentro de `BoxDecoration` |
| `Expanded` da error | No está directamente dentro de `Row`/`Column`/`Flex` | Moverlo como hijo directo |
| Cambios no se ven | Cambios en `main`/`pubspec`/assets | Hot restart (`R`) o reiniciar |
| Botón gris | `onPressed: null` | Poner `() {}` o la acción |
| Texto cortado | Falta ancho | `Expanded` / `Flexible` + `overflow: TextOverflow.ellipsis` |

---

## 14. Comandos útiles

```bash
flutter pub get          # instalar dependencias / assets nuevos
flutter run              # ejecutar
flutter run -d linux     # ejecutar en escritorio Linux
flutter run -d chrome    # ejecutar en navegador
flutter analyze          # ver errores y warnings
dart format .            # formatear código
flutter clean            # limpiar si algo se comporta raro
```

En la terminal de `flutter run`: `r` = hot reload, `R` = hot restart, `q` = salir.

---

## 15. Checklist final antes de entregar

- [ ] La app compila y corre sin errores en la terminal.
- [ ] No hay franjas amarillas/negras de overflow.
- [ ] Todas las pantallas del wireframe existen.
- [ ] Cada pantalla tiene los **mismos elementos, en el mismo orden** que el wireframe.
- [ ] Textos, iconos y botones coinciden.
- [ ] Alineaciones y espacios son razonables y simétricos.
- [ ] Los botones navegan a donde indica el wireframe y se puede volver.
- [ ] Imágenes declaradas en `pubspec.yaml` y visibles.
- [ ] Probé el scroll (si aplica) hasta el final de la pantalla.
- [ ] `flutter analyze` sin errores.

---

## 16. Ejercicios de práctica (hazlos sin mirar la guía)

1. **Perfil**: AppBar "Perfil", `CircleAvatar` centrado, nombre en negrita, correo debajo, un `ElevatedButton` "Editar" y un `OutlinedButton` "Cerrar sesión".
2. **Login**: logo arriba, dos `TextField` (correo y contraseña oculta), botón de ancho completo "Entrar" y un `TextButton` "¿Olvidaste tu contraseña?".
3. **Catálogo**: `GridView.count` de 2 columnas con `Card` que contienen imagen + título + precio.
4. **Lista**: `ListView.builder` con `ListTile` (icono, título, subtítulo, flecha) y `Divider` entre ítems.
5. **Home con carrusel**: título, carrusel horizontal de imágenes redondeadas (como `home.dart`) y bloque vertical de imágenes debajo.
6. **Navegación completa**: 3 pantallas con rutas con nombre; Home → Second → Third, y botón "Volver" en cada una.
7. **Pantalla con barra inferior**: `BottomNavigationBar` de 3 ítems que cambie el cuerpo de la pantalla (Stateful).
8. **Imagen con texto encima**: `Stack` con imagen de fondo y título posicionado abajo a la izquierda.

**Reto de tiempo**: dibuja tú mismo un wireframe a mano en una hoja y recréalo en menos de 20 minutos.

---

## 17. Mini-plantilla para arrancar rápido en la prueba

```dart
import 'package:flutter/material.dart';

class Pantalla extends StatelessWidget {
  const Pantalla({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Título')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Encabezado', style: TextStyle(fontSize: 24)),
            const SizedBox(height: 12),
            // ... bloques del wireframe de arriba a abajo
            Center(
              child: ElevatedButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Volver'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

Copia, pega, renombra y ve añadiendo bloques según el wireframe.
