import 'package:babyshophub/Login.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:babyshophub/Login.dart';
import 'package:babyshophub/admin/ManageOrder.dart';
import 'package:babyshophub/admin/categories.dart';
import 'package:babyshophub/admin/User_Managment.dart';
import 'package:babyshophub/admin/categories.dart';
import 'package:babyshophub/admin/ProductAllWork.dart';


class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(

      backgroundColor: Colors.white,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          _buildHeader(),
          _buildItem(
            icon: CupertinoIcons.cart,
            title: 'Product Management',
            onTap: () => {

              Navigator.push(context, MaterialPageRoute(builder: (context) => ManageProductsScreen(),))
            },
          ),
          _buildItem(
            icon: CupertinoIcons.cart,
            title: 'Categories Management',
            onTap: () => {

              Navigator.push(context, MaterialPageRoute(builder: (context) => ManageCategoriesScreen(),))
            },
          ),
          _buildItem(
            icon: Icons. person,
            title: 'User Management',
            onTap: () => {
              Navigator.push(context, MaterialPageRoute(builder: (context) => UsersDisplayScreen(),))
            },
          ),
          _buildItem(
            icon: Icons.store,
            title: 'Order Management',
            onTap: () => {
              Navigator.push(context, MaterialPageRoute(builder: (context) => ManageOrdersScreen(),))

            },
          ),
          _buildItem(
            icon: Icons.logout_sharp,
            title: 'Sign Out',
            onTap: () => logOut(context
            ),
          ),
        ],
      ),
    );
  }

  _buildHeader() {
    return const DrawerHeader(
      decoration: BoxDecoration(color: Colors.blueAccent),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage('https://cdn-icons-png.flaticon.com/512/149/149071.png'),
            radius: 40,
          ),
          SizedBox(
            height: 20,
          ),
          Text(
            'Hamid',
            style: TextStyle(color: Colors.white, fontSize: 15),
          )
        ],
      ),
    );
  }

  _buildItem(
      {required IconData icon,
        required String title,
        required GestureTapCallback onTap}) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      iconColor: Colors.grey[700],
      textColor: Colors.black,
      onTap: onTap,
      minLeadingWidth: 5,
    );
  }
}

// logout function

void logOut(context){
  FirebaseAuth.instance.signOut();
  Navigator.pushReplacement(context, MaterialPageRoute(builder: (context) => MyLogin(),));
  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Logged out successfully!')),
  );
}
