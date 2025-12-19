import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/event.dart';

class EventService {
  final CollectionReference _events = FirebaseFirestore.instance.collection('events');

  Stream<List<Event>> getAll() {
    return _events.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Event.fromMap(doc.id, doc.data() as Map<String, dynamic>)).toList();
    });
  }

  Future<void> add(Event event) {
    return _events.add(event.toMap());
  }

  Future<void> update(Event event) {
    return _events.doc(event.id).update(event.toMap());
  }

  Future<void> delete(String id) {
    return _events.doc(id).delete();
  }
}
