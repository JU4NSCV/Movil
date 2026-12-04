import 'dart:io';

import 'package:camera/camera.dart';
import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';

class Camara extends StatefulWidget {
  const Camara({super.key});

  @override
  State<Camara> createState() => _CamaraState();
}

class _CamaraState extends State<Camara> {
  CameraController? _controller;
  Directory? _carpeta;
  List<File> _fotos = [];
  String? _error;
  bool _tomando = false;

  @override
  void initState() {
    super.initState();
    _cargarFotos();
    _iniciarCamara();
  }

  // Lee las fotos guardadas en la carpeta de la app, la mas nueva primero
  Future<void> _cargarFotos() async {
    final docs = await getApplicationDocumentsDirectory();
    final carpeta = Directory('${docs.path}/fotos');
    if (!await carpeta.exists()) {
      await carpeta.create(recursive: true);
    }
    final archivos = carpeta
        .listSync()
        .whereType<File>()
        .where((f) => f.path.endsWith('.jpg'))
        .toList();
    archivos.sort((a, b) => b.path.compareTo(a.path));
    if (!mounted) return;
    setState(() {
      _carpeta = carpeta;
      _fotos = archivos;
    });
  }

  // Busca las camaras del dispositivo y enciende la trasera
  Future<void> _iniciarCamara() async {
    try {
      final camaras = await availableCameras();
      if (camaras.isEmpty) {
        setState(() => _error = 'Este dispositivo no tiene cámara');
        return;
      }
      final camara = camaras.firstWhere(
        (c) => c.lensDirection == CameraLensDirection.back,
        orElse: () => camaras.first,
      );
      final controller = CameraController(
        camara,
        ResolutionPreset.medium,
        enableAudio: false,
      );
      await controller.initialize();
      if (!mounted) {
        await controller.dispose();
        return;
      }
      setState(() => _controller = controller);
    } on CameraException catch (e) {
      if (!mounted) return;
      setState(
        () => _error = 'No se pudo abrir la cámara: ${e.description ?? e.code}',
      );
    }
  }

  @override
  void dispose() {
    _controller?.dispose();
    super.dispose();
  }

  // Toma la foto, la copia a la carpeta de la app y la agrega a la galeria
  Future<void> _tomarFoto() async {
    final controller = _controller;
    final carpeta = _carpeta;
    if (controller == null || carpeta == null || _tomando) return;
    setState(() => _tomando = true);
    try {
      final foto = await controller.takePicture();
      final nombre = DateTime.now().millisecondsSinceEpoch;
      final guardada =
          await File(foto.path).copy('${carpeta.path}/$nombre.jpg');
      if (!mounted) return;
      setState(() {
        _fotos = [guardada, ..._fotos];
        _tomando = false;
      });
    } on CameraException catch (e) {
      if (!mounted) return;
      setState(() => _tomando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('No se pudo tomar la foto: ${e.description ?? e.code}'),
        ),
      );
    } on FileSystemException catch (e) {
      if (!mounted) return;
      setState(() => _tomando = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('No se pudo guardar la foto: ${e.message}')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final controller = _controller;

    // Contenido del recuadro: vista previa, error o cargando
    Widget contenido;
    if (controller != null) {
      // La vista previa llega girada: se invierte el tamano y se recorta con cover
      final tamano = controller.value.previewSize!;
      contenido = FittedBox(
        fit: BoxFit.cover,
        clipBehavior: Clip.hardEdge,
        child: SizedBox(
          width: tamano.height,
          height: tamano.width,
          child: CameraPreview(controller),
        ),
      );
    } else if (_error != null) {
      contenido = Center(
        child: Text(
          _error!,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Color.fromARGB(255, 130, 105, 92)),
        ),
      );
    } else {
      contenido = const Center(child: CircularProgressIndicator());
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Cámara',
          style: TextStyle(
            color: Color.fromARGB(255, 62, 43, 35),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Recuadro de la camara del dispositivo
              Center(
                child: Container(
                  width: 320,
                  height: 420,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 240, 228, 214),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ClipRect(child: SizedBox.expand(child: contenido)),
                ),
              ),
              const SizedBox(height: 16),
              // Boton tomar foto
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: controller == null || _tomando ? null : _tomarFoto,
                  icon: const Icon(Icons.camera_alt),
                  label: Text(_tomando ? 'Guardando...' : 'Tomar foto'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 176, 86, 58),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              // Bloque de fotos guardadas
              Text(
                'Fotos guardadas (${_fotos.length})',
                style: const TextStyle(
                  color: Color.fromARGB(255, 62, 43, 35),
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              if (_fotos.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 24,
                  ),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 240, 228, 214),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Text(
                    'Aún no hay fotos. Toma la primera.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: Color.fromARGB(255, 130, 105, 92),
                    ),
                  ),
                )
              else
                SizedBox(
                  height: 180,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      for (final foto in _fotos)
                        Container(
                          margin: const EdgeInsets.only(right: 8),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.file(
                              foto,
                              width: 135,
                              height: 180,
                              fit: BoxFit.cover,
                              cacheWidth: 400,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              const SizedBox(height: 24),
              // Volver
              Center(
                child: OutlinedButton(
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
