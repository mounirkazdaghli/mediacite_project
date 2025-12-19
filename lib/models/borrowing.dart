import 'package:cloud_firestore/cloud_firestore.dart';

class Borrowing {
  String id;
  String userId;
  String mediaId;
  DateTime borrowDate;
  DateTime? returnDate;
  DateTime dueDate;
  bool isReturned;
  String? qrCode; // for scan

  Borrowing({
    required this.id,
    required this.userId,
    required this.mediaId,
    required this.borrowDate,
    this.returnDate,
    required this.dueDate,
    this.isReturned = false,
    this.qrCode,
  });

  factory Borrowing.fromMap(String id, Map<String, dynamic> data) {
    return Borrowing(
      id: id,
      userId: data['userId'] ?? '',
      mediaId: data['mediaId'] ?? '',
      borrowDate: (data['borrowDate'] as Timestamp?)?.toDate() ?? DateTime.now(),
      returnDate: (data['returnDate'] as Timestamp?)?.toDate(),
      dueDate: (data['dueDate'] as Timestamp?)?.toDate() ?? DateTime.now().add(Duration(days: 14)),
      isReturned: data['isReturned'] ?? false,
      qrCode: data['qrCode'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'userId': userId,
      'mediaId': mediaId,
      'borrowDate': Timestamp.fromDate(borrowDate),
      'returnDate': returnDate != null ? Timestamp.fromDate(returnDate!) : null,
      'dueDate': Timestamp.fromDate(dueDate),
      'isReturned': isReturned,
      'qrCode': qrCode,
    };
  }
}