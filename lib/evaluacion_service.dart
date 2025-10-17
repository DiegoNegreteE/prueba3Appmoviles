import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreService {
  final CollectionReference evaluaciones =
      FirebaseFirestore.instance.collection('evaluaciones');

  Future<void> agregarEvaluacion(Map<String, dynamic> data) async {
    try {
      await evaluaciones.add(data);
      print("✅ Evaluación guardada correctamente en Firestore");
    } catch (e) {
      print("❌ Error al guardar evaluación: $e");
    }
  }
}
