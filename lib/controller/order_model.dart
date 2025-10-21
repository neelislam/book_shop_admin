import 'package:cloud_firestore/cloud_firestore.dart';

class Order {
  final String orderId;
  final String userId;
  final String address;
  final int amount;
  final String cardType;
  final DateTime createdAt;

  // 🎯 FIX: Changed from 'late final String status;' to mutable 'String status;'
  String status;

  final String transactionId;

  Order({
    required this.orderId,
    required this.userId,
    required this.address,
    required this.amount,
    required this.cardType,
    required this.createdAt,
    required this.status,
    required this.transactionId,
  });

  factory Order.fromFirestore(DocumentSnapshot doc) {
    final data = doc.data() as Map<String, dynamic>? ?? {};
    final userId = doc.reference.parent.parent?.id ?? 'unknown_user';
    final Timestamp timestamp = data['createdAt'] as Timestamp? ?? Timestamp.now();

    int parsedAmount = 0;

    if (data['amount'] != null) {
      if (data['amount'] is int) {
        parsedAmount = data['amount'];
      } else if (data['amount'] is double) {
        parsedAmount = (data['amount'] as double).toInt();
      } else if (data['amount'] is String) {
        parsedAmount = int.tryParse(data['amount']) ?? 0;
      }
    }

    return Order(
      orderId: doc.id,
      userId: userId,
      address: data['address'] as String? ?? 'N/A',
      amount: parsedAmount,
      cardType: data['cardType'] as String? ?? 'N/A',
      createdAt: timestamp.toDate(),
      status: data['status'] as String? ?? 'pending',
      transactionId: data['transactionId'] as String? ?? 'N/A',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'address': address,
      'amount': amount,
      'cardType': cardType,
      'createdAt': Timestamp.fromDate(createdAt),
      'status': status,
      'transactionId': transactionId,
    };
  }
}