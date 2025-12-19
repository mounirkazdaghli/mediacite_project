import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/event_service.dart';

class EventController extends ChangeNotifier {
  final EventService _service = EventService();
  List<Event> events = [];
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  EventController() {
    loadEvents();
  }

  void loadEvents() {
    _isLoading = true;
    notifyListeners();
    _service.getAll().listen((list) {
      events = list;
      _isLoading = false;
      notifyListeners();
    }, onError: (e) {
      // handle error
      print("Error loading events: $e");
      _isLoading = false;
      notifyListeners();
    });
  }

  Future<void> addEvent(Event event) async {
    await _service.add(event);
    // No need to call loadEvents, the stream will update automatically.
  }

  Future<void> deleteEvent(String id) async {
    await _service.delete(id);
  }
}
