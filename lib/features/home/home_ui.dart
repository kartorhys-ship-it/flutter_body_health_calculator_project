import 'package:flutter/material.dart';

import '../../app/app_theme.dart';
import '../about/about_ui.dart';
import '../bmi/bmi_ui.dart';
import '../bmr/bmr_ui.dart';

class HomeUI extends StatefulWidget {
  const HomeUI({super.key});

  @override
  State<HomeUI> createState() => _HomeUIState();
}

class _HomeUIState extends State<HomeUI> {
  int _selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Body Health Calculator')),
      body: SafeArea(
        top: false,
        bottom: false,
        child: IndexedStack(
          index: _selectedIndex,
          children: const [BmiUI(), AboutUI(), BmrUI()],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        backgroundColor: pagePink,
        elevation: 0,
        selectedItemColor: brandOrange,
        unselectedItemColor: const Color(0xFF6D686D),
        showUnselectedLabels: true,
        onTap: (index) {
          FocusScope.of(context).unfocus();
          setState(() => _selectedIndex = index);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'BMI'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'About'),
          BottomNavigationBarItem(
            icon: Icon(Icons.monitor_heart_outlined),
            label: 'BMR',
          ),
        ],
      ),
    );
  }
}
