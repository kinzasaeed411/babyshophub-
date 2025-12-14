// import 'package:babyshophub/firebase_options.dart';
//
//
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
//
// class ManageOrdersScreen extends StatefulWidget {
//   const ManageOrdersScreen({super.key});
//
//   @override
//   State<ManageOrdersScreen> createState() => _ManageOrdersScreenState();
// }
//
// class _ManageOrdersScreenState extends State<ManageOrdersScreen> {
//   final FirebaseFirestore _firestore = FirebaseFirestore.instance;
//
//   Color getStatusColor(String status) {
//     switch (status) {
//       case 'rejected':
//         return Colors.redAccent.withOpacity(0.8);
//       case 'approved':
//         return Colors.greenAccent.withOpacity(0.8);
//       case 'delivered':
//         return Colors.blue.withOpacity(0.8);
//       case 'review submitted':
//         return Colors.deepPurpleAccent.withOpacity(0.8);
//       default:
//         return Colors.white;
//     }
//   }
//
//   Widget getStatusWidget(String status, String orderId) {
//     switch (status) {
//       case 'rejected':
//         return const Text(
//           'rej-td',
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         );
//       case 'approved':
//         return IconButton(
//           icon: const Icon(Icons.thumb_up, color: Colors.white),
//           onPressed: () => _updateOrderStatus(orderId, 'delivered'),
//         );
//       case 'delivered':
//         return const Text(
//           'delv-rd',
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         );
//       case 'review submitted':
//         return const Text(
//           'all done',
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         );
//       default: // pending
//         return Row(
//           children: [
//             IconButton(
//               icon: const Icon(Icons.check, color: Colors.green),
//               onPressed: () => _updateOrderStatus(orderId, 'approved'),
//             ),
//             IconButton(
//               icon: const Icon(Icons.close, color: Colors.red),
//               onPressed: () => _updateOrderStatus(orderId, 'rejected'),
//             ),
//           ],
//         );
//     }
//   }
//
//   Future<void> _updateOrderStatus(String orderId, String status) async {
//     await _firestore.collection('orders').doc(orderId).update({'orderstatus': status});
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         leading: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: CircleAvatar(
//             backgroundColor: Colors.deepPurpleAccent,
//             child: IconButton(
//               icon: const Icon(Icons.arrow_back, color: Colors.white),
//               onPressed: () => Navigator.of(context).pop(),
//             ),
//           ),
//         ),
//         title: const Text(
//           "Manage Orders",
//           style: TextStyle(
//             color: Colors.deepPurpleAccent,
//             fontSize: 22,
//           ),
//         ),
//         centerTitle: true,
//         backgroundColor: Colors.white,
//       ),
//       body: StreamBuilder<QuerySnapshot>(
//         stream: _firestore.collection('orders').snapshots(),
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.waiting) {
//             return const Center(child: CircularProgressIndicator());
//           }
//           if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
//             return const Center(child: Text('No orders found.'));
//           }
//
//           final orders = snapshot.data!.docs;
//
//           return SingleChildScrollView(
//             child: Column(
//               children: orders.map((orderDoc) {
//                 final orderData = orderDoc.data() as Map<String, dynamic>?;
//
//                 if (orderData == null) return const SizedBox.shrink();
//
//                 final orderId = orderData['orderid'] ?? 'N/A';
//                 final orderStatus = orderData['orderstatus'] ?? 'pending';
//                 final orderQuantity = orderData['orderquantity'] ?? 'N/A';
//                 final productId = orderData['productid'] ?? 'N/A';
//                 final userId = orderData['userid'] ?? 'N/A';
//                 final orderDate = orderData['date'] ?? 'N/A';
//
//                 return FutureBuilder<DocumentSnapshot>(
//                   future: _firestore.collection('users').doc(userId).get(),
//                   builder: (context, userSnapshot) {
//                     if (userSnapshot.connectionState == ConnectionState.waiting) {
//                       return const Center(child: CircularProgressIndicator());
//                     }
//
//                     final userData = userSnapshot.data?.data() as Map<String, dynamic>?;
//
//                     return FutureBuilder<DocumentSnapshot>(
//                       future: _firestore.collection('products').doc(productId).get(),
//                       builder: (context, productSnapshot) {
//                         if (productSnapshot.connectionState == ConnectionState.waiting) {
//                           return const Center(child: CircularProgressIndicator());
//                         }
//
//                         final productData = productSnapshot.data?.data() as Map<String, dynamic>?;
//
//                         return Container(
//                           margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
//                           padding: const EdgeInsets.all(8.0),
//                           decoration: BoxDecoration(
//                             color: getStatusColor(orderStatus),
//                             borderRadius: BorderRadius.circular(8.0),
//                             border: Border.all(
//                               color: Colors.deepPurpleAccent,
//                               width: 1.0,
//                             ),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.grey.withOpacity(0.5),
//                                 spreadRadius: 1,
//                                 blurRadius: 5,
//                                 offset: const Offset(0, 3),
//                               ),
//                             ],
//                           ),
//                           child: Row(
//                             children: [
//                               // Product image
//                               ClipRRect(
//                                 borderRadius: BorderRadius.circular(8.0),
//                                 child: Image.network(
//                                   productData?['productimage'] ?? '',
//                                   height: 60.0,
//                                   width: 60.0,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                               const SizedBox(width: 16.0),
//                               // Column for product and user details
//                               Expanded(
//                                 child: Column(
//                                   crossAxisAlignment: CrossAxisAlignment.start,
//                                   children: [
//                                     Text(
//                                       productData?['productname'] ?? 'Unknown Product',
//                                       style: const TextStyle(
//                                         fontSize: 18,
//                                         fontWeight: FontWeight.bold,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 4.0),
//                                     Text('Quantity: $orderQuantity'),
//                                     const SizedBox(height: 4.0),
//                                     Text('Order ID: $orderId'),
//                                     const SizedBox(height: 4.0),
//                                     Text('by: ${userData?['username'] ?? 'Unknown User'}'),
//                                     const SizedBox(height: 4.0),
//                                     Text(userData?['useremail'] ?? ''),
//                                     const SizedBox(height: 4.0),
//                                     Text(orderDate),
//                                   ],
//                                 ),
//                               ),
//                               // Status or action icons
//                               getStatusWidget(orderStatus, orderId),
//                             ],
//                           ),
//                         );
//                       },
//                     );
//                   },
//                 );
//               }).toList(),
//             ),
//           );
//         },
//       ),
//     );
//   }
// }
//
//


import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ManageOrdersScreen extends StatefulWidget {
  const ManageOrdersScreen({super.key});

  @override
  State<ManageOrdersScreen> createState() => _ManageOrdersScreenState();
}

class _ManageOrdersScreenState extends State<ManageOrdersScreen> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Color getStatusColor(String status) {
    switch (status) {
      case 'rejected':
        return Colors.redAccent.withOpacity(0.8);
      case 'approved':
        return Colors.greenAccent.withOpacity(0.8);
      case 'delivered':
        return Colors.blue.withOpacity(0.8);
      case 'review submitted':
        return Colors.deepPurpleAccent.withOpacity(0.8);
      default:
        return Colors.white;
    }
  }

  Widget getStatusWidget(String status, String docId) {
    switch (status) {
      case 'rejected':
        return const Text(
          'Rejected',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        );
      case 'approved':
        return IconButton(
          icon: const Icon(Icons.thumb_up, color: Colors.white),
          onPressed: () => _updateOrderStatus(docId, 'delivered'),
        );
      case 'delivered':
        return const Text(
          'Delivered',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        );
      case 'review submitted':
        return const Text(
          'All Done',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        );
      default: // pending
        return Row(
          children: [
            IconButton(
              icon: const Icon(Icons.check, color: Colors.green),
              onPressed: () => _updateOrderStatus(docId, 'approved'),
            ),
            IconButton(
              icon: const Icon(Icons.close, color: Colors.red),
              onPressed: () => _updateOrderStatus(docId, 'rejected'),
            ),
          ],
        );
    }
  }

  Future<void> _updateOrderStatus(String docId, String status) async {
    if (docId.isEmpty) return;
    await _firestore.collection('orders').doc(docId).update({'orderstatus': status});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Manage Orders"),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.deepPurpleAccent,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore.collection('orders').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No orders found.'));
          }

          final orders = snapshot.data!.docs;

          return ListView.builder(
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final orderDoc = orders[index];
              final orderData = orderDoc.data() as Map<String, dynamic>?;

              if (orderData == null) return const SizedBox.shrink();

              final docId = orderDoc.id;
              final orderStatus = orderData['orderstatus'] ?? 'pending';
              final orderQuantity = orderData['orderquantity']?.toString() ?? '0';
              final orderDate = orderData['date'] ?? 'No date';
              final productId = orderData['productid']?.toString() ?? '';
              final userId = orderData['userid']?.toString() ?? '';

              // Guard against empty IDs
              if (productId.isEmpty || userId.isEmpty) return const SizedBox.shrink();

              return FutureBuilder<DocumentSnapshot>(
                future: _firestore.collection('products').doc(productId).get(),
                builder: (context, productSnap) {
                  if (!productSnap.hasData || productSnap.data?.data() == null) {
                    return const SizedBox.shrink();
                  }
                  final productData = productSnap.data!.data() as Map<String, dynamic>?;

                  return FutureBuilder<DocumentSnapshot>(
                    future: _firestore.collection('users').doc(userId).get(),
                    builder: (context, userSnap) {
                      if (!userSnap.hasData || userSnap.data?.data() == null) {
                        return const SizedBox.shrink();
                      }
                      final userData = userSnap.data!.data() as Map<String, dynamic>?;

                      return Container(
                        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: getStatusColor(orderStatus),
                          borderRadius: BorderRadius.circular(10),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.grey.withOpacity(0.3),
                              blurRadius: 5,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Row(
                          children: [
                            ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.network(
                                productData?['productimage'] ??
                                    'https://via.placeholder.com/60',
                                height: 60,
                                width: 60,
                                fit: BoxFit.cover,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(productData?['productname'] ?? 'Unknown Product',
                                      style: const TextStyle(
                                          fontSize: 16, fontWeight: FontWeight.bold)),
                                  Text("Qty: $orderQuantity"),
                                  Text("Order ID: $docId"),
                                  Text("By: ${userData?['username'] ?? 'Unknown User'}"),
                                  Text(userData?['useremail'] ?? 'No Email'),
                                  Text(orderDate),
                                ],
                              ),
                            ),
                            getStatusWidget(orderStatus, docId),
                          ],
                        ),
                      );
                    },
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
