import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../models/provider_products.dart';

class Productos extends StatefulWidget {
  const Productos({super.key});

  @override
  State<Productos> createState() => _ProductosState();
}

class _ProductosState extends State<Productos> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Lectura de archivos JSON',
          style: TextStyle(
            color: Color.fromARGB(255, 62, 43, 35),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: FutureBuilder(
        future: readJsonData(),
        builder: (context, data) {
          if (data.hasError) {
            return Center(child: Text("${data.error}"));
          } else if (data.hasData) {
            // Creacion de la lista de productos que llegan de la lectura del archivo json
            var items = data.data as List<ProductDataModel>;
            return ListView.builder(
              itemCount: items.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 5,
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 8,
                    ),
                    child: Row(
                      children: [
                        // Imagen del producto
                        Image.network(
                          items[index].imageURL.toString(),
                          width: 80,
                          height: 80,
                          fit: BoxFit.cover,
                        ),
                        const SizedBox(width: 12),
                        // Datos del producto
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                items[index].name.toString(),
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 62, 43, 35),
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                items[index].category.toString(),
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 130, 105, 92),
                                  fontSize: 14,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  const Text(
                                    'Antes: ',
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 130, 105, 92),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "\$${items[index].oldPrice ?? items[index].price ?? '0'}",
                                    style: const TextStyle(
                                      color: Color.fromARGB(255, 130, 105, 92),
                                      fontSize: 14,
                                      decoration: TextDecoration.lineThrough,
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Text(
                                    'Ahora: ',
                                    style: TextStyle(
                                      color: Color.fromARGB(255, 176, 86, 58),
                                      fontSize: 12,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                  Text(
                                    "\$${items[index].price ?? items[index].oldPrice ?? '0'}",
                                    style: const TextStyle(
                                      color: Color.fromARGB(255, 176, 86, 58),
                                      fontSize: 16,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            );
          } else {
            // Cargando
            return const Center(child: CircularProgressIndicator());
          }
        },
      ),
    );
  }

  // Lectura del archivo json
  Future<List<ProductDataModel>> readJsonData() async {
    final jsondata = await rootBundle.loadString('data/products.json');
    final list = json.decode(jsondata) as List<dynamic>;

    return list.map((e) => ProductDataModel.fromJson(e)).toList();
  }
}
