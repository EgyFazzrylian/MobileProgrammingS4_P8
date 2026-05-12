import 'package:flutter/material.dart';
import 'package:flutter_p8/pages/profile.dart';
import 'package:flutter_p8/pages/dashboard.dart';
import 'package:salomon_bottom_bar/salomon_bottom_bar.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  final List<Widget> _pages = [DashboardPage(), ProfilePage()];

  var currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'UTS Mobile Programming',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: Scaffold(
        body: _pages[currentPage],
        bottomNavigationBar: SalomonBottomBar(
          currentIndex: currentPage,
          onTap: (i) => setState(() => currentPage = i),
          margin: const EdgeInsets.symmetric(horizontal: 200, vertical: 10),
          items: [
            SalomonBottomBarItem(
              icon: Icon(Icons.auto_stories),
              title: Text("Beranda"),
              selectedColor: Color.fromARGB(255, 106, 110, 50),
            ),
            SalomonBottomBarItem(
              icon: Icon(Icons.person),
              title: Text("Profile"),
              selectedColor: Color.fromARGB(255, 106, 110, 50),
            ),
          ],
        ),
      ),
    );
  }
}
