import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:fixmate_ai/features/my_repairs/model/repair_report.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class MyRepairsService {
  final FirebaseFirestore firestore;
  final FirebaseAuth auth;

  MyRepairsService({required this.firestore, required this.auth});

  CollectionReference<Map<String, dynamic>> get _collection {
    final uid = auth.currentUser?.uid;

    if (uid == null) {
      throw Exception('User is not authenticated.');
    }

    return firestore.collection('users').doc(uid).collection('my_repairs');
  }

  Future<String> saveRepair(RepairReport report) async {
    final doc = _collection.doc();

    await doc.set(report.toMap());

    return doc.id;
  }

  Stream<List<RepairReport>> getRepairs() {
    return _collection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs
              .map((doc) => RepairReport.fromMap(doc.id, doc.data()))
              .toList(),
        );
  }

  Future<void> deleteRepair(String id) async {
    await _collection.doc(id).delete();
  }

  Future<void> deleteAllRepairs() async {
    final snapshot = await _collection.get();

    if (snapshot.docs.isEmpty) return;

    final batch = firestore.batch();

    for (final doc in snapshot.docs) {
      batch.delete(doc.reference);
    }

    await batch.commit();
  }

  Future<bool> isSaved(String id) async {
    final doc = await _collection.doc(id).get();
    return doc.exists;
  }
}

final myRepairsServiceProvider = Provider<MyRepairsService>((ref) {
  return MyRepairsService(
    firestore: FirebaseFirestore.instance,
    auth: FirebaseAuth.instance,
  );
});
