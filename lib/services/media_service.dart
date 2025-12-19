import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/media.dart';

class MediaService {
  final _db = FirebaseFirestore.instance.collection("medias");

  Stream<List<Media>> getAll() {
    return _db.snapshots().map((snapshot) {
      return snapshot.docs.map((d) => Media.fromMap(d.id, d.data())).toList();
    });
  }

  Future<void> add(Media media) async {
    await _db.add(media.toMap());
  }

  Future<void> update(Media media) async {
    await _db.doc(media.id).update(media.toMap());
  }

  Future<void> delete(String id) async {
    await _db.doc(id).delete();
  }
}
