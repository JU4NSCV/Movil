import 'package:flutter/material.dart';
import 'package:flutter_application_5/services/firebase_service.dart';

class AddLugar extends StatefulWidget {
  const AddLugar({super.key});

  @override
  State<AddLugar> createState() => _AddLugarState();
}

class _AddLugarState extends State<AddLugar> {
  final TextEditingController nameController = TextEditingController();
  final TextEditingController imgController = TextEditingController();
  final TextEditingController descController = TextEditingController();
  final TextEditingController catController = TextEditingController();
  final TextEditingController latController = TextEditingController();
  final TextEditingController longController = TextEditingController();
  bool _guardando = false;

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

  Future<void> _guardar() async {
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
      await addLugar(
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
      ).showSnackBar(SnackBar(content: Text('No se pudo guardar: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Agregar lugar',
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
                'Nuevo lugar de Colombia',
                style: TextStyle(
                  color: Color.fromARGB(255, 62, 43, 35),
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              const Text(
                'Se guardará en Firebase y aparecerá en la lista',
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
                        hintText: '-3.9895',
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
                        hintText: '-79.2041',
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
                  onPressed: _guardando ? null : _guardar,
                  icon: _guardando
                      ? const SizedBox(
                          width: 18,
                          height: 18,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : const Icon(Icons.save),
                  label: Text(_guardando ? 'Guardando...' : 'Guardar'),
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
