import 'package:flutter/material.dart';
import '../models/borrowing.dart';
import '../services/borrowing_service.dart';

class BorrowingController extends ChangeNotifier {
  final BorrowingService _service = BorrowingService();
  List<Borrowing> borrowings = [];

  BorrowingController() {
    loadBorrowings();
  }

  void loadBorrowings() {
    _service.getAll().listen((list) {
      borrowings = list;
      notifyListeners();
    });
  }

  Future<void> borrowMedia(String userId, String mediaId) async {
    Borrowing borrowing = Borrowing(
      id: '', // will be set by service
      userId: userId,
      mediaId: mediaId,
      borrowDate: DateTime.now(),
      dueDate: DateTime.now().add(Duration(days: 14)),
    );
    await _service.add(borrowing);
    loadBorrowings();
  }

  Future<void> returnMedia(String borrowingId) async {
    await _service.returnBorrowing(borrowingId);
    loadBorrowings();
  }

  List<Borrowing> getUserBorrowings(String userId) {
    return borrowings.where((b) => b.userId == userId && !b.isReturned).toList();
  }

  List<Borrowing> getOverdueBorrowings() {
    return borrowings.where((b) => !b.isReturned && b.dueDate.isBefore(DateTime.now())).toList();
  }
}