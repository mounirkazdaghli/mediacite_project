import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/borrowing.dart';

class BorrowingService {
  final CollectionReference _collection = FirebaseFirestore.instance.collection('borrowings');

  Stream<List<Borrowing>> getAll() {
    return _collection.snapshots().map((snapshot) =>
        snapshot.docs.map((doc) => Borrowing.fromMap(doc.id, doc.data() as Map<String, dynamic>)).toList());
  }

  Future<void> add(Borrowing borrowing) async {
    await _collection.add(borrowing.toMap());
  }

  Future<void> update(Borrowing borrowing) async {
    await _collection.doc(borrowing.id).update(borrowing.toMap());
  }

  Future<void> delete(String id) async {
    await _collection.doc(id).delete();
  }

  Future<void> returnBorrowing(String id) async {
    await _collection.doc(id).update({
      'isReturned': true,
      'returnDate': Timestamp.now(),
    });
  }
}