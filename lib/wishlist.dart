import 'package:flutter/material.dart';

class MyWishlistScreen extends StatelessWidget {
  final String userid;

  const MyWishlistScreen({super.key, required this.userid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My Wishlist"),
        backgroundColor: Colors.black,
      ),
      backgroundColor: Colors.black,
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildWishlistItem("Baby Shoes", "assets/shoes.png"),
          _buildWishlistItem("Baby Toy", "assets/toy.png"),
          _buildWishlistItem("Baby Dress", "assets/dress.png"),
        ],
      ),
    );
  }

  Widget _buildWishlistItem(String name, String image) {
    return Card(
      color: Colors.grey[900],
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: Colors.white,
          child: Icon(Icons.favorite, color: Colors.red),
        ),
        title: Text(name, style: const TextStyle(color: Colors.white)),
        subtitle: const Text("Price: PKR 1500", style: TextStyle(color: Colors.white70)),
        trailing: Icon(Icons.arrow_forward_ios, color: Colors.white70),
      ),
    );
  }
}
