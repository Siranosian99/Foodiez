import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/admin/views/fetched_food_data.dart';
import '../widgets/bottom_navi_bar.dart';
import 'notification_screen.dart';
import 'user_screen.dart';

class AdminPanel extends StatefulWidget {
  const AdminPanel({super.key});

  @override
  State<AdminPanel> createState() => _AdminPanelState();
}

class _AdminPanelState extends State<AdminPanel> {
  int _selectedIndex = 1;

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  final List<Widget> _screens = [
    FetchedCategories(),
    UserListScreen(),
    SendNotificationScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          centerTitle: true,
            title: Text(
          'Admin Panel',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            letterSpacing: 1.2,
            color: Colors.amber.shade800,
            shadows: [
              Shadow(
                offset: const Offset(1, 2),
                blurRadius: 4,
                color: Colors.black.withValues(alpha: 0.2),
              ),
            ],
          ),
        )),
        body: _screens[_selectedIndex],
        bottomNavigationBar: NaviBottom(
          index: _selectedIndex,
          onTap: _onItemTapped,
        ));
  }
}
