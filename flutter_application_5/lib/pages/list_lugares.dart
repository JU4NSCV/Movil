import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:flutter_application_5/services/firebase_service.dart';

class ListLugares extends StatefulWidget {
  const ListLugares({super.key});

  @override
  State<ListLugares> createState() => _ListLugaresState();
}

class _ListLugaresState extends State<ListLugares> {
  // Futuro que trae los lugares de Firestore; se recrea para refrescar
  late Future<List> _lugares = getLugares();

  void _recargar() {
    setState(() {
      _lugares = getLugares();
    });
  }

  Future<void> _confirmarEliminar(Map lugar) async {
    final bool? aceptar = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('¿Eliminar lugar?'),
        content: Text(
          '"${lugar['nombre']}" se eliminará completamente de la base de datos.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text(
              'Eliminar',
              style: TextStyle(color: Color.fromARGB(255, 176, 58, 58)),
            ),
          ),
        ],
      ),
    );
    if (aceptar != true) return;
    await deleteLugar(lugar['uid']);
    if (!mounted) return;
    _recargar();
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Lugar eliminado')));
  }

  Future<void> _editar(Map lugar) async {
    await Navigator.pushNamed(
      context,
      '/edit',
      arguments: {
        'nombre': lugar['nombre'],
        'img': lugar['img'],
        'descripcion': lugar['descripcion'],
        'categoria': lugar['categoria'],
        'lat': lugar['lat'],
        'long': lugar['long'],
        'uid': lugar['uid'],
      },
    );
    if (!mounted) return;
    _recargar();
  }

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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(
          SnackBar(content: Text('No se pudo guardar el me gusta: $e')));
    }
  }

  Future<void> _agregar() async {
    await Navigator.pushNamed(context, '/add');
    if (!mounted) return;
    _recargar();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Lugares de Colombia',
          style: TextStyle(
            color: Color.fromARGB(255, 62, 43, 35),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _agregar,
        backgroundColor: const Color.fromARGB(255, 176, 86, 58),
        foregroundColor: Colors.white,
        icon: const Icon(Icons.add_location_alt),
        label: const Text('Agregar'),
      ),
      body: FutureBuilder<List>(
        future: _lugares,
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return _MensajeCentral(
              icono: Icons.cloud_off,
              titulo: 'No se pudieron cargar los datos',
              detalle: '${snapshot.error}',
              onReintentar: _recargar,
            );
          }
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }
          final lugares = snapshot.data!;
          if (lugares.isEmpty) {
            return _MensajeCentral(
              icono: Icons.place_outlined,
              titulo: 'Aún no hay lugares',
              detalle: 'Toca "Agregar" para guardar el primero en Firebase.',
              onReintentar: _recargar,
            );
          }
          return RefreshIndicator(
            onRefresh: () async {
              _recargar();
              await _lugares;
            },
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
              children: [
                // Encabezado con el total de registros
                Container(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.cloud_done,
                        color: Color.fromARGB(255, 176, 86, 58),
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${lugares.length} ${lugares.length == 1 ? 'lugar guardado' : 'lugares guardados'}',
                              style: const TextStyle(
                                color: Color.fromARGB(255, 62, 43, 35),
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const Text(
                              'Datos en tiempo real desde Firebase',
                              style: TextStyle(
                                color: Color.fromARGB(255, 130, 105, 92),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                // Tarjetas de lugares
                for (final lugar in lugares)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: const Color.fromARGB(255, 247, 241, 232),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    clipBehavior: Clip.antiAlias,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Imagen del lugar
                        Image.network(
                          '${lugar['img']}',
                          width: double.infinity,
                          height: 200,
                          fit: BoxFit.cover,
                          loadingBuilder: (context, child, progress) {
                            if (progress == null) return child;
                            return const SizedBox(
                              height: 200,
                              child: Center(child: CircularProgressIndicator()),
                            );
                          },
                          errorBuilder: (context, error, stackTrace) {
                            return const SizedBox(
                              height: 200,
                              child: Center(
                                child: Icon(
                                  Icons.broken_image_outlined,
                                  size: 48,
                                  color: Color.fromARGB(255, 190, 165, 150),
                                ),
                              ),
                            );
                          },
                        ),
                        Container(
                          padding: const EdgeInsets.fromLTRB(16, 14, 16, 4),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  const Icon(
                                    Icons.place,
                                    color: Color.fromARGB(255, 176, 86, 58),
                                    size: 20,
                                  ),
                                  const SizedBox(width: 6),
                                  Expanded(
                                    child: Text(
                                      '${lugar['nombre']}',
                                      style: const TextStyle(
                                        color: Color.fromARGB(255, 62, 43, 35),
                                        fontSize: 20,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 8),
                              Text(
                                '${lugar['descripcion']}',
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 130, 105, 92),
                                  fontSize: 14,
                                ),
                              ),
                              // Categorías
                              if ((lugar['categoria'] as List).isNotEmpty) ...[
                                const SizedBox(height: 12),
                                Wrap(
                                  spacing: 8,
                                  runSpacing: 8,
                                  children: [
                                    for (final categoria
                                        in lugar['categoria'] as List)
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: const Color.fromARGB(
                                            255,
                                            176,
                                            86,
                                            58,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Text(
                                          '$categoria',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 12,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              ],
                            ],
                          ),
                        ),
                        // Mapa (OpenStreetMap) con la ubicación (lat y long)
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
                                    interactionOptions:
                                        const InteractionOptions(
                                      flags: InteractiveFlag.pinchZoom |
                                          InteractiveFlag.doubleTapZoom,
                                    ),
                                  ),
                                  children: [
                                    // Mosaicos de OpenStreetMap
                                    TileLayer(
                                      urlTemplate:
                                          'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                                      userAgentPackageName:
                                          'com.example.flutter_application_5',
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
                                          child: const Icon(
                                            Icons.location_on,
                                            color: Color.fromARGB(
                                              255,
                                              176,
                                              86,
                                              58,
                                            ),
                                            size: 40,
                                          ),
                                        ),
                                      ],
                                    ),
                                    // Créditos obligatorios de OpenStreetMap
                                    const SimpleAttributionWidget(
                                      source: Text('© OpenStreetMap'),
                                    ),
                                  ],
                                )
                              : const Center(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Icon(
                                        Icons.location_off,
                                        color:
                                            Color.fromARGB(255, 190, 165, 150),
                                        size: 36,
                                      ),
                                      SizedBox(height: 6),
                                      Text(
                                        'Ubicación no disponible',
                                        style: TextStyle(
                                          color: Color.fromARGB(
                                            255,
                                            130,
                                            105,
                                            92,
                                          ),
                                          fontSize: 13,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                        ),
                        // Acciones
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Row(
                            children: [
                              // Me gusta
                              IconButton(
                                onPressed: () => _darMeGusta(lugar),
                                icon: const Icon(
                                  Icons.favorite,
                                  color: Color.fromARGB(255, 200, 50, 70),
                                ),
                              ),
                              Text(
                                '${lugar['me-gusta']}',
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 62, 43, 35),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: () => _editar(lugar),
                                icon: const Icon(Icons.edit, size: 18),
                                label: const Text('Editar'),
                              ),
                              TextButton.icon(
                                onPressed: () => _confirmarEliminar(lugar),
                                icon: const Icon(Icons.delete, size: 18),
                                label: const Text('Eliminar'),
                                style: TextButton.styleFrom(
                                  foregroundColor: const Color.fromARGB(
                                    255,
                                    176,
                                    58,
                                    58,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}

// Mensaje centrado para errores y lista vacía
class _MensajeCentral extends StatelessWidget {
  const _MensajeCentral({
    required this.icono,
    required this.titulo,
    required this.detalle,
    required this.onReintentar,
  });

  final IconData icono;
  final String titulo;
  final String detalle;
  final VoidCallback onReintentar;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icono,
                size: 64, color: const Color.fromARGB(255, 190, 165, 150)),
            const SizedBox(height: 16),
            Text(
              titulo,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color.fromARGB(255, 62, 43, 35),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              detalle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Color.fromARGB(255, 130, 105, 92),
                fontSize: 13,
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: onReintentar,
              icon: const Icon(Icons.refresh),
              label: const Text('Reintentar'),
            ),
          ],
        ),
      ),
    );
  }
}
