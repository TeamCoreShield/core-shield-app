import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/statistic_card.dart';
import '../widgets/fact_card.dart';
import '../data/sample_data.dart';
import 'fact_details_screen.dart';

class DashboardScreen extends StatelessWidget {
  // Receives navigation instructions from MainNavigation
  final ValueChanged<int> onNavigate;

  const DashboardScreen({super.key, required this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 25),

                children: [
                  // Welcome section
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 25, 20, 18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Welcome to Core Shield 👋",
                          style: TextStyle(
                            color: AppColors.heading,
                            fontFamily: AppTypography.headingFontFamily,
                            fontSize: 23,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 7),
                        Text(
                          "Explore, monitor and protect our coral reefs.",
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Monitoring status card
                  Container(
                    margin: const EdgeInsets.symmetric(horizontal: 20),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),

                    child: Row(
                      children: [
                        Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            color: AppColors.teal.withValues(alpha: 0.2),
                            borderRadius: BorderRadius.circular(13),
                          ),
                          child: const Icon(
                            Icons.monitor_heart_outlined,
                            color: AppColors.aqua,
                            size: 26,
                          ),
                        ),

                        const SizedBox(width: 13),

                        const Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "REEF MONITORING STATUS",
                                style: TextStyle(
                                  color: AppColors.text,
                                  fontSize: 9,
                                  letterSpacing: 0.8,
                                ),
                              ),
                              SizedBox(height: 6),
                              Text(
                                "Healthy Conditions",
                                style: TextStyle(
                                  color: AppColors.heading,
                                  fontFamily: AppTypography.headingFontFamily,
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              SizedBox(height: 4),
                              Text(
                                "Hikkaduwa Coral Reef",
                                style: TextStyle(
                                  color: AppColors.aqua,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                          ),
                        ),

                        const Icon(
                          Icons.check_circle,
                          color: AppColors.aqua,
                          size: 27,
                        ),
                      ],
                    ),
                  ),

                  // Statistics heading
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 25, 20, 13),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Environmental Overview",
                          style: TextStyle(
                            color: AppColors.heading,
                            fontFamily: AppTypography.headingFontFamily,
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        TextButton(
                          // Navigate to Reports tab (index 1)
                          onPressed: () => onNavigate(1),
                          child: const Text("View reports"),
                        ),
                      ],
                    ),
                  ),

                  // Statistics grid
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.5,

                      children: const [
                        StatisticCard(
                          title: "Temperature",
                          value: "28.4°C",
                          subtitle: "Water temperature",
                          icon: Icons.thermostat,
                          iconColor: AppColors.accent,
                        ),

                        StatisticCard(
                          title: "pH Level",
                          value: "8.1",
                          subtitle: "Water acidity",
                          icon: Icons.water_drop_outlined,
                        ),

                        StatisticCard(
                          title: "Turbidity",
                          value: "2.4 NTU",
                          subtitle: "Water clarity",
                          icon: Icons.waves,
                          iconColor: AppColors.accent,
                        ),

                        StatisticCard(
                          title: "Reef Status",
                          value: "Healthy",
                          subtitle: "Current condition",
                          icon: Icons.favorite_outline,
                        ),
                      ],
                    ),
                  ),

                  // Quick access section
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 26, 20, 13),
                    child: const Text(
                      "Explore Core Shield",
                      style: TextStyle(
                        color: AppColors.heading,
                        fontFamily: AppTypography.headingFontFamily,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      children: [
                        // First row: Reports and Reef Facts
                        Row(
                          children: [
                            Expanded(
                              child: _quickButton(
                                icon: Icons.bar_chart_rounded,
                                title: "Reports",
                                subtitle: "View statistics",
                                color: AppColors.teal,
                                onTap: () => onNavigate(1),
                              ),
                            ),

                            const SizedBox(width: 12),

                            Expanded(
                              child: _quickButton(
                                icon: Icons.menu_book_rounded,
                                title: "Reef Facts",
                                subtitle: "Learn more",
                                color: AppColors.accent,
                                onTap: () => onNavigate(2),
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 12),

                        // Second row: Explore Map
                        Row(
                          children: [
                            Expanded(
                              child: _quickButton(
                                icon: Icons.map_outlined,
                                title: "Explore Map",
                                subtitle: "Find reef locations",
                                color: AppColors.primary,
                                onTap: () => onNavigate(3),
                              ),
                            ),

                            const Expanded(child: SizedBox()),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Recent facts
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 26, 20, 13),
                    child: const Text(
                      "Discover Coral Reefs",
                      style: TextStyle(
                        color: AppColors.heading,
                        fontFamily: AppTypography.headingFontFamily,
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: FactCard(
                      fact: coralFacts[0],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) =>
                                FactDetailsScreen(fact: coralFacts[0]),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable dashboard shortcut
  Widget _quickButton({
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),

      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: BorderRadius.circular(15),
          border: Border.all(color: AppColors.border),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 25),
            const SizedBox(height: 13),

            Text(
              title,
              style: const TextStyle(
                color: AppColors.heading,
                fontFamily: AppTypography.headingFontFamily,
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 4),

            Text(
              subtitle,
              style: const TextStyle(color: AppColors.secondary, fontSize: 10),
            ),
          ],
        ),
      ),
    );
  }
}
