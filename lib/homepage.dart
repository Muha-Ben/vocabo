// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:vocabo/pages/languages_page.dart';
import 'package:vocabo/pages/lessons_page.dart';
import 'package:vocabo/pages/to_review.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  int _selectedIndex = 0;
  // show the selected page
  Widget _showSelectedPage() {
    if (_selectedIndex == 0) return LessonsPage();
    if (_selectedIndex == 1) return ToReview();
    return LanguagesPage();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (value) {
          setState(() {
            _selectedIndex = value;
          });
        },
        destinations: [
          NavigationDestination(
            icon: Icon(Icons.book_rounded),
            label: 'Lessons',
          ),
          NavigationDestination(
            icon: Icon(Icons.diamond_rounded),
            label: 'Review',
          ),
          NavigationDestination(icon: Icon(Icons.language), label: 'Languages'),
        ],
      ),

      body: _showSelectedPage(),
    );
  }
}
