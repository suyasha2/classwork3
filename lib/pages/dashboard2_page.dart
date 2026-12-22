import 'package:classwork3/pages/profile_pages.dart';
import 'package:flutter/material.dart';
import 'package:classwork3/pages/arithmetic_page.dart';
import 'package:classwork3/pages/area_of_circle_page.dart';
import 'package:classwork3/pages/simple_interest_page.dart';


class Dashboard2Page extends StatefulWidget {
  const Dashboard2Page({super.key});

  @override
  State<Dashboard2Page> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<Dashboard2Page> {
  int _selectedIndex = 0;

  final List<String> _titles = [
    'Arithmetic Calc',
    'Area of Circle',
    'Simple Interest',
    'Students',
  ];

  final List<Widget> _pages = [
    const ArithmeticPage(),
    const AreaOfCirclePage(),
    const SimpleInterestPage(),
    const Profile(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.amber.shade50,
      appBar: AppBar(
        title: Text(_titles[_selectedIndex]),
        centerTitle: true,
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black87,
        elevation: 0,
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Colors.amber,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.black87,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calculate_outlined),
            label: 'Arithmetic',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.circle),
            label: 'Area of Circle',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.percent),
            label: 'Interest',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.groups),
            label: 'Students',
          ),
        ],
      ),
    );
  }
}