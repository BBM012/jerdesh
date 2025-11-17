import 'package:flutter/material.dart';
import 'package:jerdesh_moscow/ui/pages/home/home_page.dart';
import 'package:jerdesh_moscow/ui/pages/home/profile/profile_page.dart';

class StatePage extends StatefulWidget {
  const StatePage({super.key});

  @override
  State<StatePage> createState() => _StatePageState();
}

class _StatePageState extends State<StatePage> {
  int screenIndex = 0;

  int bottomBarIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: screenIndex,
          children: [HomePage(), ProfilePage()],
        ),
      ),
      backgroundColor: Colors.white,
      bottomNavigationBar: BottomNavigationBar(
        onTap: (i) {
          setState(() {
            bottomBarIndex = i;

            if (i == 0) {
              screenIndex = 0;
            } else if (i == 4) {
              screenIndex = 1;
            } else {}
          });
        },

        currentIndex: bottomBarIndex,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Главная'),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Избранные',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.add_circle, size: 36),
            label: '',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.list), label: 'Объявления'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Профиль'),
        ],
      ),
    );
  }
}