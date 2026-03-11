import 'package:flutter/material.dart';
import '../home/home_screen.dart';
import '../events/events_screen.dart';
import '../qr/qr_screen.dart';
import '../profile/profile_screen.dart';
import '../prices/prices_screen.dart';
import '../../widgets/bottom_nav.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});
  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _currentIndex = 2;

  // Use a Set to track which screens have been opened — for lazy init
  final Set<int> _visited = {2}; // Start with home open

  Widget _buildScreen(int index) {
    switch (index) {
      case 0:
        return const PricesScreen();
      case 1:
        return const EventsScreen();
      case 2:
        return const HomeScreen();
      case 3:
        return QrScreen(isActive: _currentIndex == 3);
      case 4:
        return const ProfileScreen();
      default:
        return const HomeScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: List.generate(5, (i) {
          // Only render screens that have been visited
          if (!_visited.contains(i)) return const SizedBox.shrink();
          return Offstage(
            offstage: _currentIndex != i,
            child: _buildScreen(i),
          );
        }),
      ),
      bottomNavigationBar: BottomNav(
        currentIndex: _currentIndex,
        onTap: (i) {
          setState(() {
            _visited.add(i);
            _currentIndex = i;
          });
        },
      ),
    );
  }
}
