import 'package:flutter/material.dart';
import 'dashboard_screen.dart';
import 'bible_verse_screen.dart';
import 'weather_screen.dart';
import 'diary_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = [
    const DashboardScreen(),
    const DiaryScreen(),
    const WeatherScreen(),
    const BibleVerseScreen(),
  ];

  Widget _buildHomeIcon(bool isSelected) {
    return Container(
      width: 32,
      height: 32,
      child: Stack(
        children: [
          Icon(
            isSelected ? Icons.home : Icons.home_outlined,
            size: 28,
            color: isSelected ? const Color(0xFF1976D2) : Colors.grey.shade500,
          ),
          Positioned(
            bottom: 2,
            left: 8,
            child: Icon(
              Icons.favorite,
              size: 12,
              color: isSelected ? const Color(0xFF1976D2) : Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDiaryIcon(bool isSelected) {
    return Icon(
      isSelected ? Icons.book : Icons.book_outlined,
      size: 28,
      color: isSelected ? const Color(0xFF1976D2) : Colors.grey.shade500,
    );
  }

  Widget _buildWeatherIcon(bool isSelected) {
    return Container(
      width: 32,
      height: 32,
      child: Stack(
        children: [
          Positioned(
            top: 8,
            left: 4,
            child: Icon(
              Icons.cloud,
              size: 20,
              color: isSelected ? const Color(0xFF1976D2) : Colors.grey.shade500,
            ),
          ),
          Positioned(
            top: 2,
            right: 2,
            child: Icon(
              Icons.wb_sunny,
              size: 16,
              color: isSelected ? const Color(0xFF1976D2) : Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBibleVerseIcon(bool isSelected) {
    return Container(
      width: 32,
      height: 32,
      child: Stack(
        children: [
          Icon(
            isSelected ? Icons.menu_book : Icons.menu_book_outlined,
            size: 28,
            color: isSelected ? const Color(0xFF1976D2) : Colors.grey.shade500,
          ),
          Positioned(
            top: 6,
            right: 6,
            child: Icon(
              Icons.add,
              size: 12,
              color: isSelected ? const Color(0xFF1976D2) : Colors.grey.shade500,
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: Container(
        height: 90,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              spreadRadius: 0,
              blurRadius: 10,
              offset: const Offset(0, -2),
            ),
          ],
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
          selectedItemColor: const Color(0xFF1976D2),
          unselectedItemColor: Colors.grey.shade500,
          backgroundColor: Colors.white,
          elevation: 0,
          selectedFontSize: 12,
          unselectedFontSize: 12,
          items: [
            BottomNavigationBarItem(
              icon: _buildHomeIcon(_selectedIndex == 0),
              label: 'Dashboard',
            ),
            BottomNavigationBarItem(
              icon: _buildDiaryIcon(_selectedIndex == 1),
              label: 'Diary',
            ),
            BottomNavigationBarItem(
              icon: _buildWeatherIcon(_selectedIndex == 2),
              label: 'Weather',
            ),
            BottomNavigationBarItem(
              icon: _buildBibleVerseIcon(_selectedIndex == 3),
              label: 'Bible Verse',
            ),
          ],
        ),
      ),
    );
  }
} 