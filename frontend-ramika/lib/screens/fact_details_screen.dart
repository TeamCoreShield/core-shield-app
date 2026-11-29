import 'package:material_ui/material_ui.dart';

import '../models/coral_fact.dart';
import '../theme/app_theme.dart';

class FactDetailsScreen extends StatelessWidget {
  final CoralFact fact;

  const FactDetailsScreen({super.key, required this.fact});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      body: CustomScrollView(
        slivers: [
          // Image header and back button
          SliverAppBar(
            expandedHeight: 260,
            pinned: true,
            backgroundColor: AppColors.card,
            foregroundColor: AppColors.heading,

            actions: [
              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Bookmark feature coming soon!"),
                    ),
                  );
                },
                icon: const Icon(Icons.bookmark_border),
              ),

              IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Share feature coming soon!")),
                  );
                },
                icon: const Icon(Icons.share_outlined),
              ),
            ],

            flexibleSpace: FlexibleSpaceBar(
              background: Image.network(
                fact.image,
                fit: BoxFit.cover,

                errorBuilder: (_, _, _) {
                  return Container(
                    color: AppColors.card,
                    child: const Icon(
                      Icons.waves,
                      color: AppColors.heading,
                      size: 60,
                    ),
                  );
                },
              ),
            ),
          ),

          // Fact article content
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // Category
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.lightAqua,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      fact.category.toUpperCase(),
                      style: const TextStyle(
                        color: AppColors.teal,
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Title
                  Text(
                    fact.title,
                    style: const TextStyle(
                      color: AppColors.heading,
                      fontFamily: AppTypography.headingFontFamily,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                    ),
                  ),

                  const SizedBox(height: 12),

                  // Introduction
                  Text(
                    fact.description,
                    style: const TextStyle(
                      color: AppColors.secondary,
                      fontSize: 15,
                      height: 1.7,
                    ),
                  ),

                  const SizedBox(height: 22),

                  const Divider(color: AppColors.border),

                  const SizedBox(height: 20),

                  const Text(
                    "Understanding the Ecosystem",
                    style: TextStyle(
                      color: AppColors.heading,
                      fontFamily: AppTypography.headingFontFamily,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 13),

                  // Detailed information
                  Text(
                    fact.detail,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 14,
                      height: 1.9,
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Did you know card
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),

                    decoration: BoxDecoration(
                      color: AppColors.card,
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppColors.border),
                    ),

                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        const Icon(
                          Icons.lightbulb_outline,
                          color: AppColors.aqua,
                          size: 30,
                        ),

                        const SizedBox(height: 12),

                        const Text(
                          "DID YOU KNOW?",
                          style: TextStyle(
                            color: AppColors.aqua,
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),

                        const SizedBox(height: 10),

                        Text(
                          fact.didYouKnow,
                          style: const TextStyle(
                            color: AppColors.heading,
                            fontSize: 15,
                            height: 1.6,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 27),

                  const Text(
                    "How Can We Help?",
                    style: TextStyle(
                      color: AppColors.heading,
                      fontFamily: AppTypography.headingFontFamily,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 15),

                  _actionTile(
                    Icons.delete_outline,
                    "Reduce plastic waste",
                    "Avoid single-use plastics and dispose of waste responsibly.",
                  ),

                  _actionTile(
                    Icons.water_drop_outlined,
                    "Protect water quality",
                    "Help prevent harmful pollutants from entering the ocean.",
                  ),

                  _actionTile(
                    Icons.science_outlined,
                    "Support reef monitoring",
                    "Encourage scientific research and regular monitoring.",
                  ),

                  const SizedBox(height: 20),

                  // Footer
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(18),

                    decoration: BoxDecoration(
                      color: AppColors.card,
                      border: Border.all(color: AppColors.border),
                      borderRadius: BorderRadius.circular(16),
                    ),

                    child: const Column(
                      children: [
                        Icon(
                          Icons.shield_outlined,
                          color: AppColors.teal,
                          size: 32,
                        ),

                        SizedBox(height: 8),

                        Text(
                          "CORE SHIELD",
                          style: TextStyle(
                            color: AppColors.heading,
                            fontFamily: AppTypography.headingFontFamily,
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                          ),
                        ),

                        SizedBox(height: 5),

                        Text(
                          "Protecting our blue planet.",
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Reusable conservation action
  Widget _actionTile(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Container(
            width: 43,
            height: 43,
            decoration: BoxDecoration(
              color: AppColors.card,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: AppColors.teal),
          ),

          const SizedBox(width: 13),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.heading,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  description,
                  style: const TextStyle(
                    color: AppColors.secondary,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
