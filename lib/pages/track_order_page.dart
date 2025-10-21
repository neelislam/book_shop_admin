import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import '../controller/order_controller.dart';

class TrackOrderPage extends StatelessWidget {
  const TrackOrderPage({super.key});

  // Status color mapping
  Color _getStatusColor(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return Colors.orange;
      case 'shipped':
        return Colors.blue;
      case 'delivered':
        return Colors.green;
      case 'cancelled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  // Helper method to build the status dropdown and handle invalid status values.
  Widget _buildStatusDropdown(OrdersController controller, dynamic order) {
    const List<String> validStatuses = ['pending', 'shipped', 'delivered', 'cancelled'];

    final String currentStatus = order.status;

    // This logic ensures 'value' is always one of the 'items' to prevent the assertion crash.
    final String dropdownValue = validStatuses.contains(currentStatus)
        ? currentStatus
        : validStatuses.first;

    return DropdownButton<String>(
      value: dropdownValue,
      items: validStatuses
          .map(
            (status) => DropdownMenuItem<String>(
          value: status,
          child: Text(
            status.toUpperCase(),
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
          ),
        ),
      )
          .toList(),
      onChanged: (val) {
        if (val != null) {
          controller.updateOrderStatus(order, val);
        }
      },
      dropdownColor: Colors.grey[850],
      underline: const SizedBox(),
      iconEnabledColor: Colors.white,
      style: const TextStyle(color: Colors.white),
    );
  }

  @override
  Widget build(BuildContext context) {
    final OrdersController controller = Get.put(OrdersController());

    if (controller.allOrders.isEmpty && !controller.isLoading.value) {
      controller.fetchOrders();
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Orders'),
        backgroundColor: Theme.of(context).primaryColor,
      ),
      body: Obx(() {
        if (controller.isLoading.value && controller.allOrders.isEmpty) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.allOrders.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.receipt_long, size: 80, color: Colors.grey),
                const SizedBox(height: 10),
                const Text(
                  "No orders found.",
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: controller.fetchOrders,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Retry Fetch'),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: controller.fetchOrders,
          child: ListView.builder(
            itemCount: controller.allOrders.length,
            itemBuilder: (context, index) {
              final order = controller.allOrders[index];
              final formattedDate = DateFormat('MMM d, yyyy h:mm a').format(order.createdAt);

              return Card(
                margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Order ID + Status Dropdown
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            'Order #${order.orderId.length > 8 ? order.orderId.substring(0, 8) : order.orderId}',
                            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8),
                            decoration: BoxDecoration(
                              color: _getStatusColor(order.status),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            // ✅ CALLING THE CORRECTED HELPER METHOD HERE ✅
                            child: _buildStatusDropdown(controller, order),
                          ),
                        ],
                      ),
                      const Divider(),
                      _buildDetailRow('User ID:', order.userId, Icons.person),
                      _buildDetailRow('Date:', formattedDate, Icons.calendar_today),
                      _buildDetailRow('Amount:', '\$${order.amount.toString()}', Icons.monetization_on),
                      _buildDetailRow('Payment:', order.cardType, Icons.payment),
                      _buildDetailRow('Transaction:', order.transactionId, Icons.receipt_long),
                      _buildDetailRow('Address:', order.address, Icons.location_on),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      }),
    );
  }

  // Helper row builder
  Widget _buildDetailRow(String label, String value, IconData icon) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2.0),
      child: Row(
        children: [
          Icon(icon, size: 16, color: Colors.grey[600]),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          const SizedBox(width: 4),
          Expanded(
            child: Text(
              value,
              overflow: TextOverflow.ellipsis,
            ),
          ),
        ],
      ),
    );
  }
}