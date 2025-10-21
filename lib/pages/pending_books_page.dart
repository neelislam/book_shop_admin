import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../pending_book_history_page.dart';


class PendingBooksPage extends StatelessWidget {
  const PendingBooksPage({super.key});

  // Approve book and move to approvedBooks
  Future<void> approveBook(String bookId, Map<String, dynamic> bookData) async {
    final firestore = FirebaseFirestore.instance;
    await firestore.collection('approvedBooks').add(bookData);
    await firestore.collection('pendingBooks').doc(bookId).delete();
    Get.snackbar('Approved', 'Book approved successfully!');
  }

  // Reject book and move to history before delete
  Future<void> rejectBook(String bookId, Map<String, dynamic> bookData) async {
    final firestore = FirebaseFirestore.instance;

    // Add a copy to pendingBookHistory before deleting
    await firestore.collection('pendingBookHistory').add({
      ...bookData,
      'status': 'Rejected',
      'actionTimestamp': FieldValue.serverTimestamp(),
    });

    await firestore.collection('pendingBooks').doc(bookId).delete();
    Get.snackbar('Rejected', 'Book rejected and moved to history.');
  }

  // Save copy of all current pending books to history
  Future<void> saveAllToHistory() async {
    final firestore = FirebaseFirestore.instance;
    final pendingBooks = await firestore.collection('pendingBooks').get();

    for (var doc in pendingBooks.docs) {
      await firestore.collection('pendingBookHistory').add({
        ...doc.data(),
        'status': 'Pending',
        'actionTimestamp': FieldValue.serverTimestamp(),
      });
    }

    Get.snackbar('Saved', 'All pending books copied to history.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pending Sell Requests'),
        actions: [
          IconButton(
            icon: const Icon(Icons.history),
            tooltip: 'View Pending Book History',
            onPressed: () {
              Get.to(() => const PendingBookHistoryPage());
            },
          ),
          IconButton(
            icon: const Icon(Icons.save_alt),
            tooltip: 'Save All to History',
            onPressed: saveAllToHistory,
          ),
        ],
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('pendingBooks')
            .orderBy('timestamp', descending: true)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data?.docs ?? [];
          if (docs.isEmpty) {
            return const Center(child: Text('No pending requests.'));
          }

          return ListView.builder(
            itemCount: docs.length,
            itemBuilder: (context, index) {
              final doc = docs[index];
              final data = doc.data() as Map<String, dynamic>;

              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: data['imageUrl'] != null && data['imageUrl'] != ''
                      ? Image.network(data['imageUrl'], width: 50, height: 50, fit: BoxFit.cover)
                      : const Icon(Icons.book, size: 50),
                  title: Text(data['title'] ?? 'No Title'),
                  subtitle: Text('By ${data['author'] ?? 'Unknown'} - ৳${data['price']}'),
                  trailing: PopupMenuButton<String>(
                    onSelected: (value) {
                      if (value == 'Approve') {
                        approveBook(doc.id, data);
                      } else if (value == 'Reject') {
                        rejectBook(doc.id, data);
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'Approve', child: Text('Approve')),
                      PopupMenuItem(value: 'Reject', child: Text('Reject')),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
