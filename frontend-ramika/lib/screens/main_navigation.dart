
import 'package:material_ui/material_ui.dart';

import 'dashboard_screen.dart';
import 'reports_screen.dart';
import 'facts_screen.dart';
import 'map_screen.dart';

import '../widgets/app_bottom_navigation.dart';

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {

  // Currently selected tab
  int selectedIndex = 0;

  // Change the selected screen
  void _selectPage(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {

    // All main application screens
    final List<Widget> pages = [

      DashboardScreen(
        onNavigate: _selectPage,
      ),

      const ReportsScreen(),

      const FactsScreen(),

      MapScreen(
        onNavigate: _selectPage,
      ),
    ];

    return Scaffold(
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),

      // Shared bottom navigation
      bottomNavigationBar: AppBottomNavigation(
        selectedIndex: selectedIndex,
        onDestinationSelected: _selectPage,
      ),
    );
  }
}
