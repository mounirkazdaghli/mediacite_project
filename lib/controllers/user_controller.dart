import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/auth_service.dart';

class UserController extends ChangeNotifier {
  final AuthService _authService = AuthService();
  UserModel? currentUser;

  UserController() {
    loadCurrentUser();
  }

  void loadCurrentUser() {
    _authService.getCurrentUser().listen((user) {
      currentUser = user;
      notifyListeners();
    });
  }

  Future<void> updateUser(UserModel user) async {
    await _authService.updateUser(user);
    loadCurrentUser();
  }

  Future<void> addToFavorites(String mediaId) async {
    if (currentUser != null) {
      currentUser!.favoriteMediaIds.add(mediaId);
      await updateUser(currentUser!);
    }
  }

  Future<void> removeFromFavorites(String mediaId) async {
    if (currentUser != null) {
      currentUser!.favoriteMediaIds.remove(mediaId);
      await updateUser(currentUser!);
    }
  }

  Future<void> registerForEvent(String eventId) async {
    if (currentUser != null) {
      currentUser!.registeredEventIds.add(eventId);
      await updateUser(currentUser!);
    }
  }

  Future<void> unregisterFromEvent(String eventId) async {
    if (currentUser != null) {
      currentUser!.registeredEventIds.remove(eventId);
      await updateUser(currentUser!);
    }
  }
}