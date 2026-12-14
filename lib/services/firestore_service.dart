import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/favorit.dart';

/// BONUS 3 (Firestore): salinan favorit di Cloud Firestore: users/{uid}/favorit/{faunaId}.
class FirestoreService {
  FirestoreService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> _koleksi(String uid) =>
      _firestore.collection('users').doc(uid).collection('favorit');

  Future<List<Favorit>> ambilSemua(String uid) async {
    final snapshot = await _koleksi(uid).get();
    return snapshot.docs.map((doc) => Favorit.fromMap(doc.data())).toList();
  }

  Future<void> simpan(String uid, Favorit favorit) {
    return _koleksi(uid).doc('${favorit.faunaId}').set(favorit.toMap());
  }

  Future<void> hapus(String uid, int faunaId) {
    return _koleksi(uid).doc('$faunaId').delete();
  }
}
