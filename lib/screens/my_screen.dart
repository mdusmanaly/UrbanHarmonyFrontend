import 'package:flutter/material.dart';
import 'package:urban_harmony/screens/about_us.dart';
import 'package:urban_harmony/screens/details_screen.dart';
import 'package:urban_harmony/screens/home_screen.dart';
import 'package:urban_harmony/screens/homeownerprofile_screen.dart';

class MyScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      routes: {
        '/details':(context)=>DetailPage({})
      },
        debugShowCheckedModeBanner: false,
        home: DefaultTabController(
            length: 3,
            child: Scaffold(
              body: TabBarView(
                  children: [HomePage(), AboutUs(), ProfileScreen()]),
              bottomNavigationBar: const TabBar(
                tabs: [
                  Tab(
                    child: Icon(
                      Icons.home,
                      semanticLabel: "Home",
                    ),
                  ),
                  Tab(
                    child: Icon(Icons.abc, semanticLabel: "About"),
                  ),
                  Tab(
                    child: Icon(
                      Icons.contact_mail,
                      semanticLabel: "Contact",
                    ),
                  ),
                ],
              ),
            )));
  }
}
