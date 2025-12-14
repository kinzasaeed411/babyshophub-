import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class UserOrdersScreen extends StatelessWidget {
  final String userId; // Logged-in user ka ID

  const UserOrdersScreen({super.key, required this.userId});

  Color getStatusColor(String status) {
    switch (status) {
      case 'approved':
        return Colors.green.withOpacity(0.8);
      case 'rejected':
        return Colors.red.withOpacity(0.8);
      case 'delivered':
        return Colors.blue.withOpacity(0.8);
      case 'review submitted':
        return Colors.deepPurple.withOpacity(0.8);
      default:
        return Colors.orange.withOpacity(0.5);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.orange,
        title: const Text("My Orders"),
        centerTitle: true,
      ),

      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance
            .collection('orders')
            .where("userid", isEqualTo: userId)
            .snapshots(),

        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.data!.docs.isEmpty) {
            return const Center(child: Text("No orders found"));
          }

          final orders = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.all(10),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final data = orders[index].data() as Map<String, dynamic>;

              return FutureBuilder<DocumentSnapshot>(
                future: FirebaseFirestore.instance
                    .collection("products")
                    .doc(data['productid'])
                    .get(),

                builder: (context, productSnap) {
                  if (!productSnap.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final product = productSnap.data!.data() as Map<String, dynamic>?;

                  return Container(
                    padding: const EdgeInsets.all(10),
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: getStatusColor(data['orderstatus']),
                      borderRadius: BorderRadius.circular(12),
                    ),

                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // PRODUCT IMAGE
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: Image.network(
                            product?['productimage'] ?? '',
                            height: 70,
                            width: 70,
                            fit: BoxFit.cover,
                          ),
                        ),

                        const SizedBox(width: 15),

                        // PRODUCT + ORDER INFO
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product?['productname'] ?? "Product",
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),

                              const SizedBox(height: 5),
                              Text("Qty: ${data['orderquantity']}"),
                              Text("Order ID: ${data['orderid']}"),
                              Text("Date: ${data['date']}"),

                              const SizedBox(height: 5),
                              Text(
                                "Status: ${data['orderstatus']}",
                                style: const TextStyle(fontWeight: FontWeight.bold),
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
