import 'package:flutter/material.dart';
import '../models/media.dart';
import '../services/media_service.dart';

class MediaController extends ChangeNotifier {
  final MediaService _service = MediaService();
  List<Media> medias = [];
  List<Media> filteredMedias = [];
  String searchQuery = '';
  String selectedCategory = '';
  bool showAvailableOnly = false;
  bool _isLoading = false;

  bool get isLoading => _isLoading;

  MediaController() {
    loadMedias();
  }

  void loadMedias() {
    _isLoading = true;
    notifyListeners();
    _service.getAll().listen((list) {
      medias = list;
      applyFilters();
      _isLoading = false;
      notifyListeners();
    }, onError: (e) {
      // handle error
      _isLoading = false;
      notifyListeners();
    });
  }

  void applyFilters() {
    filteredMedias = medias.where((media) {
      bool matchesSearch = searchQuery.isEmpty ||
          media.title.toLowerCase().contains(searchQuery.toLowerCase()) ||
          media.author.toLowerCase().contains(searchQuery.toLowerCase()) ||
          media.tags.any((tag) => tag.toLowerCase().contains(searchQuery.toLowerCase()));
      bool matchesCategory = selectedCategory.isEmpty || media.category == selectedCategory;
      bool matchesAvailability = !showAvailableOnly || media.available;
      return matchesSearch && matchesCategory && matchesAvailability;
    }).toList();
  }

  void setSearchQuery(String query) {
    searchQuery = query;
    applyFilters();
    notifyListeners();
  }

  void setCategory(String category) {
    selectedCategory = category;
    applyFilters();
    notifyListeners();
  }

  void setShowAvailableOnly(bool value) {
    showAvailableOnly = value;
    applyFilters();
    notifyListeners();
  }

  Future<void> addMedia(Media m) async {
    await _service.add(m);
  }

  Future<void> updateMedia(Media m) async {
    await _service.update(m);
  }

  Future<void> deleteMedia(String id) async {
    await _service.delete(id);
  }

  List<String> getCategories() {
    return medias.map((m) => m.category).toSet().toList();
  }
}
