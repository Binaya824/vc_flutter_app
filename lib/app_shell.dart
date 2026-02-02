import 'package:flutter/material.dart';
import 'package:vc_flutter_app/ui/widgets/navigation/custom_navbar.dart';
import 'package:vc_flutter_app/ui/pages/home_page.dart';
// import 'rooms_page.dart'; // you’ll create later

class AppShell extends StatefulWidget {
  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int selectedIndex = 0;

  final pages = [
    HomePage(),
    // RoomsPage(), // dummy for now
  ];

  void onNavTap(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: pages[selectedIndex],
      bottomNavigationBar: CustomNavBar(),
    );
  }
}
