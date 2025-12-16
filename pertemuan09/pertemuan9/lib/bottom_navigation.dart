import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'shared_preferences.dart';

class DynamicBottomNavBar extends StatefulWidget {
  const DynamicBottomNavBar({super.key});

  @override
  _DynamicBottomNavBarState createState() => _DynamicBottomNavBarState();
}

class _DynamicBottomNavBarState extends State<DynamicBottomNavBar> {
  int _currentPageIndex = 0;

  final List<Widget> _pages = <Widget>[MyHome(), MyShared()];

  void onTabTapped(int index) {
    setState(() {
      _currentPageIndex = index;
    });
  }

  // Definisikan warna oranye untuk konsistensi
  static const Color primaryOrange = Colors.orange;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentPageIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentPageIndex,
        onTap: onTabTapped,
        // PERUBAHAN: Mengganti Colors.green menjadi Colors.orange
        backgroundColor: primaryOrange, 
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.last_page_rounded),
            label: 'Shared Preferences',
          ),
        ],
      ),
    );
  }
}