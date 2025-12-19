import 'package:cloud_firestore/cloud_firestore.dart';

enum UserRole { visitor, user, admin }

class UserModel {
  String id;
  String email;
  String name;
  UserRole role;
  bool isActive;
  DateTime? createdAt;
  List<String> borrowedMediaIds; // for history
  List<String> favoriteMediaIds; // wishlist
  List<String> registeredEventIds;

  UserModel({
    required this.id,
    required this.email,
    required this.name,
    this.role = UserRole.user,
    this.isActive = true,
    this.createdAt,
    this.borrowedMediaIds = const [],
    this.favoriteMediaIds = const [],
    this.registeredEventIds = const [],
  });

  factory UserModel.fromMap(String id, Map<String, dynamic> data) {
    return UserModel(
      id: id,
      email: data['email'] ?? '',
      name: data['name'] ?? '',
      role: UserRole.values[data['role'] ?? 1], // default to user
      isActive: data['isActive'] ?? true,
      createdAt: (data['createdAt'] as Timestamp?)?.toDate(),
      borrowedMediaIds: List<String>.from(data['borrowedMediaIds'] ?? []),
      favoriteMediaIds: List<String>.from(data['favoriteMediaIds'] ?? []),
      registeredEventIds: List<String>.from(data['registeredEventIds'] ?? []),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'name': name,
      'role': role.index,
      'isActive': isActive,
      'createdAt': createdAt != null ? Timestamp.fromDate(createdAt!) : null,
      'borrowedMediaIds': borrowedMediaIds,
      'favoriteMediaIds': favoriteMediaIds,
      'registeredEventIds': registeredEventIds,
    };
  }
}