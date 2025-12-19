import 'package:cloud_firestore/cloud_firestore.dart';

class Media {
  String id;
  String title;
  String author;
  String category;
  String genre;
  String summary;
  int pages; // or duration for videos
  String coverUrl;
  bool available;
  double rating;
  List<String> tags;
  String barcode; // for QR/Barcode scanning
  DateTime? addedDate;

  Media({
    required this.id,
    required this.title,
    required this.author,
    required this.category,
    this.genre = '',
    this.summary = '',
    this.pages = 0,
    this.coverUrl = '',
    this.available = true,
    this.rating = 0.0,
    this.tags = const [],
    this.barcode = '',
    this.addedDate,
  });

  factory Media.fromMap(String id, Map<String, dynamic> data) {
    return Media(
      id: id,
      title: data['title'] ?? '',
      author: data['author'] ?? '',
      category: data['category'] ?? '',
      genre: data['genre'] ?? '',
      summary: data['summary'] ?? '',
      pages: (data['pages'] ?? 0) is int ? data['pages'] : int.parse('${data['pages'] ?? 0}'),
      coverUrl: data['coverUrl'] ?? '',
      available: data['available'] ?? true,
      rating: (data['rating'] ?? 0.0) is double ? data['rating'] : double.parse('${data['rating'] ?? 0.0}'),
      tags: List<String>.from(data['tags'] ?? []),
      barcode: data['barcode'] ?? '',
      addedDate: (data['addedDate'] as Timestamp?)?.toDate(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      "title": title,
      "author": author,
      "category": category,
      "genre": genre,
      "summary": summary,
      "pages": pages,
      "coverUrl": coverUrl,
      "available": available,
      "rating": rating,
      "tags": tags,
      "barcode": barcode,
      "addedDate": addedDate != null ? Timestamp.fromDate(addedDate!) : null,
    };
  }
}
