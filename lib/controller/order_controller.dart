import 'package:cloud_firestore/cloud_firestore.dart' hide Order;
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'order_model.dart'; // Ensure this points to the file above

class OrdersController extends GetxController {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  RxList<Order> allOrders = <Order>[].obs;
  RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchOrders();
  }

  Future<void> fetchOrders() async {
    if (isLoading.value) return;

    isLoading.value = true;

    try {
      final snapshot = await firestore.collectionGroup('orders').get();
      final fetchedOrders = snapshot.docs.map((doc) => Order.fromFirestore(doc)).toList();
      fetchedOrders.sort((a, b) => b.createdAt.compareTo(a.createdAt));
      allOrders.assignAll(fetchedOrders);
    } catch (e) {
      Get.snackbar('Error', 'Failed to fetch orders: $e', colorText: Colors.red);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> updateOrderStatus(Order order, String newStatus) async {
    final DocumentReference orderRef = firestore
        .collection('users')
        .doc(order.userId)
        .collection('orders')
        .doc(order.orderId);

    print('Attempting to update order at path: ${orderRef.path} to status: $newStatus');

    try {
      await orderRef.update({'status': newStatus});

      // ✅ FIX: This update now works because 'status' is mutable in the model.
      order.status = newStatus;

      // ✅ FIX: This explicitly triggers the rebuild of the Obx listener on TrackOrderPage.
      allOrders.refresh();

      Get.snackbar('Success', 'Order status updated to ${newStatus.toUpperCase()}', colorText: Colors.green);
    } catch (e) {
      print('Firestore Update Error: $e');
      Get.snackbar('Error', 'Failed to update status: $e', colorText: Colors.red, duration: const Duration(seconds: 5));
    }
  }
}