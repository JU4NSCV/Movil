import 'package:flutter/material.dart';
import 'package:flutter_application_5/services/firebase_service.dart';

class EditLugar extends StatefulWidget {
  const EditLugar({super.key});

  @override
  State<EditLugar> createState() => _EditLugarState();
}

class _EditLugarState extends State<EditLugar> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController imgController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController catController = TextEditingController();
  final TextEditingController latController = TextEditingController();
  final TextEditingController longController = TextEditingController();
  late Map arguments;
  bool _cargado = false;
  bool _guardando = false;

  // Los datos se cargan una sola vez para no pisar lo que el usuario escribe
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
    longController.text =
        arguments['long'] == null ? '' : '${arguments['long']}';
    _cargado = true;
  }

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

  @override
  void dispose() {
    latController.dispose();
    longController.dispose();
    catController.dispose();
    nameController.dispose();
    imgController.dispose();
    descController.dispose();
    super.dispose();
  }

  Future<void> _actualizar() async {
    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Ingresa el nombre')));
      return;
    }
    double? lat;
    double? long;
    try {
      lat = _coordenada(latController.text, 90);
      long = _coordenada(longController.text, 180);
    } on FormatException {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Latitud entre -90 y 90, longitud entre -180 y 180',
          ),
        ),
      );
      return;
    }
    setState(() => _guardando = true);
    try {
      await updateLugar(
        arguments['uid'],
        nameController.text.trim(),
        imgController.text.trim(),
        descController.text.trim(),
        catController.text
            .split(',')
            .map((c) => c.trim())
            .where((c) => c.isNotEmpty)
            .toList(),
        lat,
        long,
      );
      if (!mounted) return;
      Navigator.pop(context);
    } catch (e) {
      if (!mounted) return;
      setState(() => _guardando = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('No se pudo actualizar: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Editar lugar',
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
              // Encabezado
              const Text(
                'Modificar lugar',
                style: TextStyle(
                  color: Color.fromARGB(255, 62, 43, 35),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Los cambios se actualizan en Firebase',
                style: TextStyle(
                  color: Color.fromARGB(255, 130, 105, 92),
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 24),
              // Campos
              TextField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Nombre',
                  prefixIcon: const Icon(Icons.place),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: imgController,
                keyboardType: TextInputType.url,
                decoration: InputDecoration(
                  labelText: 'URL de la imagen',
                  prefixIcon: const Icon(Icons.image),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: descController,
                maxLines: 4,
                decoration: InputDecoration(
                  labelText: 'Descripción',
                  alignLabelWithHint: true,
                  prefixIcon: const Icon(Icons.notes),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: catController,
                decoration: InputDecoration(
                  labelText: 'Categorías (separadas por coma)',
                  hintText: 'Aventura, Restaurante',
                  prefixIcon: const Icon(Icons.label),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              // Ubicación para el mapa
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: latController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      decoration: InputDecoration(
                        labelText: 'Latitud',
                        prefixIcon: const Icon(Icons.my_location),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextField(
                      controller: longController,
                      keyboardType: const TextInputType.numberWithOptions(
                        decimal: true,
                        signed: true,
                      ),
                      decoration: InputDecoration(
                        labelText: 'Longitud',
                        prefixIcon: const Icon(Icons.explore),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              // Botones
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _guardando ? null : _actualizar,
                  icon: _guardando
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.check),
                  label: Text(_guardando ? 'Actualizando...' : 'Actualizar'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 176, 86, 58),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: const Text('Cancelar'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
