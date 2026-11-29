import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../data/sample_data.dart';
import '../models/coral_fact.dart';
import '../widgets/app_header.dart';
import '../widgets/fact_card.dart';
import 'fact_details_screen.dart';

class FactsScreen extends StatefulWidget {
  const FactsScreen({super.key});

  @override
  State<FactsScreen> createState() => _FactsScreenState();
}

class _FactsScreenState extends State<FactsScreen> {
  String selectedCategory = "All";
  String searchText = "";

  final List<String> categories = [
    "All",
    "Marine Life",
    "Importance",
    "Threats",
    "Conservation",
  ];

  @override
  Widget build(BuildContext context) {
    // Filter facts according to search and category
    final filteredFacts = coralFacts.where((fact) {
      final matchesCategory =
          selectedCategory == "All" || fact.category == selectedCategory;

      final matchesSearch =
          fact.title.toLowerCase().contains(searchText.toLowerCase()) ||
          fact.description.toLowerCase().contains(searchText.toLowerCase());

      return matchesCategory && matchesSearch;
    }).toList();

    return Scaffold(
      backgroundColor: AppColors.background,

      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(),

            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 20),

                children: [
                  // Page title
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 23, 20, 15),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Coral Reef Facts",
                          style: TextStyle(
                            color: AppColors.heading,
                            fontFamily: AppTypography.headingFontFamily,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 7),
                        Text(
                          "Discover the wonders of our underwater world.",
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Featured fact
                  _featuredFact(),

                  // Search field
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: TextField(
                      onChanged: (value) {
                        setState(() {
                          searchText = value;
                        });
                      },

                      decoration: InputDecoration(
                        hintText: "Search coral reef facts...",
                        prefixIcon: const Icon(Icons.search),
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Category filters
                  SizedBox(
                    height: 43,
                    child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      itemCount: categories.length,

                      itemBuilder: (context, index) {
                        final category = categories[index];
                        final isSelected = selectedCategory == category;

                        return Padding(
                          padding: const EdgeInsets.only(right: 9),
                          child: ChoiceChip(
                            label: Text(category),
                            selected: isSelected,

                            onSelected: (_) {
                              setState(() {
                                selectedCategory = category;
                              });
                            },

                            selectedColor: AppColors.primary,
                            backgroundColor: AppColors.card,
                            showCheckmark: false,

                            labelStyle: TextStyle(
                              color: isSelected
                                  ? AppColors.background
                                  : AppColors.heading,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),

                            side: BorderSide.none,
                          ),
                        );
                      },
                    ),
                  ),

                  // Facts list heading
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 23, 20, 13),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Explore Facts",
                          style: TextStyle(
                            color: AppColors.heading,
                            fontFamily: AppTypography.headingFontFamily,
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        Text(
                          "${filteredFacts.length} facts",
                          style: const TextStyle(
                            color: AppColors.secondary,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Display filtered fact cards
                  if (filteredFacts.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(30),
                      child: Center(
                        child: Text(
                          "No matching facts found.",
                          style: TextStyle(color: AppColors.secondary),
                        ),
                      ),
                    )
                  else
                    ...filteredFacts.map(
                      (fact) => Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: FactCard(
                          fact: fact,

                          onTap: () {
                            _openFactDetails(fact);
                          },
                        ),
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

  // Featured coral reef information
  Widget _featuredFact() {
    return Container(
      height: 215,
      margin: const EdgeInsets.fromLTRB(20, 5, 20, 17),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        image: const DecorationImage(
          image: NetworkImage(
            "https://images.unsplash.com/photo-1546026423-cc4642628d2b?w=1000",
          ),
          fit: BoxFit.cover,
        ),
      ),

      child: Container(
        padding: const EdgeInsets.all(19),

        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              AppColors.background.withValues(alpha: 0.96),
            ],
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,

          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
              decoration: BoxDecoration(
                color: AppColors.teal,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text(
                "DID YOU KNOW?",
                style: TextStyle(
                  color: AppColors.background,
                  fontSize: 10,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 12),

            const Text(
              "Coral reefs support approximately 25% of all marine species!",
              style: TextStyle(
                color: AppColors.heading,
                fontFamily: AppTypography.headingFontFamily,
                fontSize: 19,
                fontWeight: FontWeight.bold,
                height: 1.3,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Navigate to selected fact
  void _openFactDetails(CoralFact fact) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => FactDetailsScreen(fact: fact)),
    );
  }
}
