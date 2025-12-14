import 'package:flutter/material.dart';
import 'package:babyshophub/login.dart';
import 'package:babyshophub/product.dart';
import 'package:babyshophub/UserProfile.dart';
import 'package:babyshophub/feedback.dart';
import 'package:babyshophub/contactus.dart';
import 'package:babyshophub/feedback_display.dart';
import 'package:babyshophub/Myorder.dart';

class DrawerWidget extends StatelessWidget {
  final VoidCallback? onClearCart; // Callback to clear cart

  const DrawerWidget({super.key, this.onClearCart});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          // ----------------- Drawer Header -----------------
          DrawerHeader(
            decoration: const BoxDecoration(
              color: Colors.orange,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                SizedBox(height: 10),
                Center(
                  child: Text(
                    'Welcome, User',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
              ],
            ),
          ),

          // ----------------- Drawer Items -----------------
          drawerItem(
            context,
            icon: Icons.home,
            title: 'Home',
            onTap: () {
              Navigator.pop(context); // Close drawer
            },
          ),

          drawerItem(
            context,
            icon: Icons.shopping_bag,
            title: 'Product',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProdList(
                    onAddToCart: (product) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text('Added: ${product['name']}'),
                              Text('Price: Rs ${product['price']}'),
                              Text('Details: ${product['details'] ?? "N/A"}'),
                            ],
                          ),
                          backgroundColor: Colors.orange,
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.feedback,
            title: 'Feedback',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FeedbackPage(),
                ),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.contact_mail,
            title: 'Contact Us',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ContactusPage(),
                ),
              );
            },
          ),
          drawerItem(
            context,
            icon: Icons.rate_review,
            title: 'Customer Review',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FeedbackDisplayPage(),
                ),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.login,
            title: 'Login',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const MyLogin(),
                ),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.logout,
            title: 'Sign Out',
            onTap: () {
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const MyLogin(),
                ),
              );
            },
          ),

          // ----------------- Clear Cart -----------------
          if (onClearCart != null)
            drawerItem(
              context,
              icon: Icons.delete,
              title: 'Clear Cart',
              onTap: () {
                onClearCart!();
                Navigator.pop(context); // Close drawer
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text("Cart cleared!"),
                    backgroundColor: Colors.orange,
                    duration: Duration(seconds: 2),
                  ),
                );
              },
            ),
        ],
      ),
    );
  }

  // ----------------- Drawer Item Widget -----------------
  Widget drawerItem(BuildContext context,
      {required IconData icon,
        required String title,
        required VoidCallback onTap}) {
    return ListTile(
      leading: Icon(icon, color: Colors.orange),
      title: Text(title),
      onTap: onTap,
    );
  }
}
