import 'package:babyshophub/admin/drawer.dart';
import 'package:babyshophub/firebase_options.dart';

import 'package:flutter/material.dart';
import 'drawer.dart' hide DrawerWidget;



class Dashboard_Page extends StatefulWidget {
  const Dashboard_Page({super.key});

  @override
  State<Dashboard_Page> createState() => _Dashboard_PageState();
}

class _Dashboard_PageState extends State<Dashboard_Page> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Center(child: Text("DASHBOARD",style: TextStyle(color: Colors.white))),
        backgroundColor: Colors.blueAccent,
      ),
      drawer:DrawerWidget() ,
    );


  }
}