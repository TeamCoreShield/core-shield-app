import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';

class AppBottomNavigation extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onDestinationSelected;

  const AppBottomNavigation({
    super.key,
    required this.selectedIndex,
    required this.onDestinationSelected,
  });

  @override
  Widget build(BuildContext context) {
    return NavigationBar(
      selectedIndex: selectedIndex,
      onDestinationSelected: onDestinationSelected,
      backgroundColor: AppColors.card,
      indicatorColor: AppColors.primary.withValues(alpha: 0.18),
      labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
      destinations: const [
        NavigationDestination(
          icon: Icon(Icons.home_outlined, color: AppColors.text),
          selectedIcon: Icon(Icons.home, color: AppColors.primary),
          label: 'Home',
        ),

        NavigationDestination(
          icon: Icon(Icons.analytics_outlined, color: AppColors.text),
          selectedIcon: Icon(Icons.analytics, color: AppColors.primary),
          label: 'Reports',
        ),

        NavigationDestination(
          icon: Icon(Icons.lightbulb_outline, color: AppColors.text),
          selectedIcon: Icon(Icons.lightbulb, color: AppColors.primary),
          label: 'Facts',
        ),

        NavigationDestination(
          icon: Icon(Icons.map_outlined, color: AppColors.text),
          selectedIcon: Icon(Icons.map, color: AppColors.primary),
          label: 'Map',
        ),
      ],
    );
  }
}
