import 'package:cloud_firestore/cloud_firestore.dart';

FirebaseFirestore db = FirebaseFirestore.instance;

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
      // lat y long se guardan para usarlos más adelante
      "lat": data['lat'],
      "long": data['long'],
      "uid": element.id,
    };
    lugares.add(lugar);
  }
  return lugares;
}

Future<void> addLugar(
  String name,
  String img,
  String desc,
  List<String> categoria,
  double? lat,
  double? long,
) async {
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

// update (no set) para conservar lat, long y me-gusta del documento
Future<void> updateLugar(
  String uid,
  String nname,
  String nimg,
  String ndesc,
  List<String> ncategoria,
  double? nlat,
  double? nlong,
) async {
  await db.collection("lugares").doc(uid).update({
    "nombre": nname,
    "img": nimg,
    "descripcion": ndesc,
    "categoria": ncategoria,
    if (nlat != null) "lat": nlat,
    if (nlong != null) "long": nlong,
  });
}

// Suma un me gusta de forma atómica en la base de datos
Future<void> likeLugar(String uid) async {
  await db.collection("lugares").doc(uid).update({
    "me-gusta": FieldValue.increment(1),
  });
}

Future<void> deleteLugar(String uid) async {
  await db.collection("lugares").doc(uid).delete();
}
