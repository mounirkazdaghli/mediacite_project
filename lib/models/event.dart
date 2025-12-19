import 'package:cloud_firestore/cloud_firestore.dart';

class Event {
  String id;
  String title;
  String description;
  DateTime date;
  String location;
  int maxParticipants;
  List<String> registeredUserIds;

  Event({
    required this.id,
    required this.title,
    required this.description,
    required this.date,
    required this.location,
    this.maxParticipants = 0,
    this.registeredUserIds = const [],
  });

  factory Event.fromMap(String id, Map<String, dynamic> data) {
    return Event(
      id: id,
      title: data['title'] ?? '',
      description: data['description'] ?? '',
      date: (data['date'] as Timestamp).toDate(),
      location: data['location'] ?? '',
      maxParticipants: data['maxParticipants'] ?? 0,
      registeredUserIds: List<String>.from(data['registeredUserIds'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'date': Timestamp.fromDate(date),
      'location': location,
      'maxParticipants': maxParticipants,
      'registeredUserIds': registeredUserIds,
    };
  }
}
