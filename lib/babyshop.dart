import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:babyshophub/drawer.dart';
import 'package:babyshophub/wishlist.dart';
import 'package:babyshophub/UserProfile.dart';

import 'package:babyshophub/product.dart';
import 'package:babyshophub/login.dart';
import 'package:babyshophub/admin/categories.dart';
class HomePage extends StatelessWidget {
  const HomePage({super.key, required String userName});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
      ),
      home: const Home(),
    );
  }
}

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  bool showSearch = false;
  int _selectedIndex = 0;

  List<Map<String, dynamic>> cart = []; // Cart list

  // Banner images
  final List<String> bannerImages = [
    "assets/images/banner1.webp",
    "assets/images/banner.webp",
    "assets/images/banner1.webp",
  ];

  int _currentBanner = 0;
  final PageController _pageController = PageController();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 3), autoSlide);
  }

  void autoSlide() {
    if (_pageController.hasClients) {
      int nextPage = (_currentBanner + 1) % bannerImages.length;
      _pageController
          .animateToPage(nextPage,
          duration: const Duration(milliseconds: 500),
          curve: Curves.easeIn)
          .then((_) {
        setState(() {
          _currentBanner = nextPage;
        });
        Future.delayed(const Duration(seconds: 3), autoSlide);
      });
    }
  }

  // Add product to cart
  void addToCart(Map<String, dynamic> product) {
    setState(() {
      cart.add(product);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product['name']} added to cart'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  // Clear cart
  void clearCart() {
    setState(() {
      cart.clear();
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Cart cleared!'),
        backgroundColor: Colors.orange,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: DrawerWidget(
        onClearCart: clearCart, // Pass callback to drawer
      ),
      // floatingActionButton: Stack(
      //   children: [
      //     FloatingActionButton(
      //       backgroundColor: Colors.orange,
      //       onPressed: () {
      //         // Show cart dialog
      //         showDialog(
      //           context: context,
      //           builder: (context) =>
      //               AlertDialog(
      //                 title: const Text('Cart Items'),
      //                 content: SizedBox(
      //                   width: double.maxFinite,
      //                   child: cart.isEmpty
      //                       ? const Center(child: Text("Your cart is empty"))
      //                       : ListView.builder(
      //                     shrinkWrap: true,
      //                     itemCount: cart.length,
      //                     itemBuilder: (context, index) {
      //                       final item = cart[index];
      //                       return ListTile(
      //                         leading: Image.network(
      //                           item['imagepath'],
      //                           width: 50,
      //                           height: 50,
      //                           fit: BoxFit.cover,
      //                         ),
      //                         title: Text(item['name']),
      //                         subtitle: Column(
      //                           crossAxisAlignment: CrossAxisAlignment.start,
      //                           children: [
      //                             Text("Price: Rs ${item['price']}"),
      //                             if (item['details'] != null &&
      //                                 item['details']!.isNotEmpty)
      //                               Text("Details: ${item['details']}"),
      //                           ],
      //                         ),
      //                       );
      //                     },
      //                   ),
      //                 ),
      //                 actions: [
      //                   TextButton(
      //                     onPressed: () => Navigator.pop(context),
      //                     child: const Text('Close'),
      //                   ),
      //                 ],
      //               ),
      //         );
      //       },
      //       child: const Icon(Icons.shopping_cart),
      //     ),
      //     if (cart.isNotEmpty)
      //       Positioned(
      //         right: 0,
      //         child: Container(
      //           padding: const EdgeInsets.all(4),
      //           decoration: const BoxDecoration(
      //             color: Colors.red,
      //             shape: BoxShape.circle,
      //           ),
      //           child: Text(
      //             '${cart.length}',
      //             style: const TextStyle(
      //                 color: Colors.white, fontWeight: FontWeight.bold),
      //           ),
      //         ),
      //       ),
      //   ],
      // ),
      floatingActionButton: Stack(
        children: [
          FloatingActionButton(
            backgroundColor: Colors.orange,
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('Cart Items'),
                  content: SizedBox(
                    width: double.maxFinite,
                    child: cart.isEmpty
                        ? const Center(child: Text("Your cart is empty"))
                        : ListView.builder(
                      shrinkWrap: true,
                      itemCount: cart.length,
                      itemBuilder: (context, index) {
                        final item = cart[index];
                        return ListTile(
                          leading: Image.network(
                            item['imagepath'],
                            width: 50,
                            height: 50,
                            fit: BoxFit.cover,
                          ),
                          title: Text(item['name']),
                          subtitle: Text("Price: Rs ${item['price']}"),
                        );
                      },
                    ),
                  ),

                  // 👇👇 UPDATED ACTION BUTTONS
                  actions: [
                    // CLOSE BUTTON
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Close'),
                    ),

                    // PLACE ORDER BUTTON
                    if (cart.isNotEmpty)
                      ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.orange,
                        ),
                        onPressed: () async {
                          // 🔥 Create order data
                          final orderData = {
                            "items": cart,
                            "totalAmount": cart.fold(
                              0,
                                  (sum, item) => sum + int.parse(item['price'].toString()),
                            ),
                            "date": DateTime.now(),
                          };

                          // 🔥 Save to Firebase
                          await FirebaseFirestore.instance
                              .collection("orders")
                              .add(orderData);

                          // 🔥 clear cart
                          setState(() => cart.clear());

                          Navigator.pop(context); // close dialog

                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Order Placed Successfully!"),
                              backgroundColor: Colors.green,
                            ),
                          );
                        },
                        child: const Text(
                          "Place Order",
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                  ],
                ),
              );
            },
            child: const Icon(Icons.shopping_cart),
          ),

          if (cart.isNotEmpty)
            Positioned(
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: const BoxDecoration(
                  color: Colors.red,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  '${cart.length}',
                  style: const TextStyle(
                      color: Colors.white, fontWeight: FontWeight.bold),
                ),
              ),
            ),
        ],
      ),



      appBar: AppBar(
        backgroundColor: Colors.orange,
        elevation: 0,
        toolbarHeight: 80,
        title: showSearch
            ? Container(
          height: 45,
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: const TextField(
            decoration: InputDecoration(
              hintText: "Search products...",
              border: InputBorder.none,
              prefixIcon: Icon(Icons.search),
            ),
          ),
        )
            : Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              "BabyShopHub",
              style: TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold),
            ),
            InkWell(
              onTap: () {
                setState(() {
                  showSearch = true;
                });
              },
              child:
              const Icon(Icons.search, color: Colors.white, size: 30),
            ),
          ],
        ),
        actions: [
          if (showSearch)
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () {
                setState(() => showSearch = false);
              },
            )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // HERO BANNER
            SizedBox(
              height: 350,
              child: Stack(
                children: [
                  PageView.builder(
                    controller: _pageController,
                    itemCount: bannerImages.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentBanner = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      return Image.asset(
                        bannerImages[index],
                        fit: BoxFit.cover,
                        width: double.infinity,
                      );
                    },
                  ),
                  Positioned(
                    bottom: 10,
                    left: 0,
                    right: 0,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        bannerImages.length,
                            (index) =>
                            Container(
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: _currentBanner == index ? 12 : 8,
                              height: _currentBanner == index ? 12 : 8,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: _currentBanner == index
                                    ? Colors.orange
                                    : Colors.white,
                              ),
                            ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Text(
                  "Categories",
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 15),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('categories')
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                        child: CircularProgressIndicator(color: Colors.orange));
                  }

                  final categories = snapshot.data!.docs;

                  if (categories.isEmpty) {
                    return const Center(child: Text("No categories found"));
                  }

                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: categories.length,
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 4,
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                    ),
                    itemBuilder: (context, index) {
                      final cat = categories[index];
                      return categoryCardDynamic(
                        cat['categoryname'],
                        cat['categoryimage'],
                      );
                    },
                  );
                },
              ),
            ),


            const SizedBox(height: 30),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16),
              child: Center(
                child: Text(
                  "Popular Products",
                  style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.black),
                ),
              ),
            ),
            const SizedBox(height: 10),
            // Pass callback to ProdList
            ProdList(onAddToCart: addToCart),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        onTap: (index) {
          setState(() => _selectedIndex = index);


          if (index == 1) {
            Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => EditProfileScreen()));
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.store), label: 'Store'),

          // BottomNavigationBarItem(icon: Icon(Icons.login), label: 'Login'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Me'),
        ],
      ),
    );
  }

  Widget categoryCard(String title, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.orange, size: 28),
          const SizedBox(height: 5),
          Text(title,
              style: const TextStyle(
                  fontSize: 11, fontWeight: FontWeight.w600)),
        ],
      ),
    );
  }


  Widget categoryCardDynamic(String title, String imageUrl) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.orange.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.orange.shade200),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 18,
            backgroundImage: NetworkImage(imageUrl),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }}
