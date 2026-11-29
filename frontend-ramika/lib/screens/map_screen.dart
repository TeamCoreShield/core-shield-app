import 'package:material_ui/material_ui.dart';

import '../data/reef_locations.dart';
import '../models/reef_location.dart';
import '../theme/app_theme.dart';
import 'reef_details_screen.dart';

class MapScreen extends StatelessWidget {
  final ValueChanged<int> onNavigate;

  const MapScreen({super.key, required this.onNavigate});

  static const Color navy = AppColors.card;
  static const Color teal = AppColors.primary;
  static const Color background = AppColors.background;

  // Open the selected reef details
  void _openReef(BuildContext context, ReefLocation reef) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ReefDetailsScreen(
          reef: reef,
          onViewReports: () {
            Navigator.pop(context);
            onNavigate(1);
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Container(
        color: background,
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Screen heading
              const Text(
                'Explore Sri Lanka',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppTypography.headingFontFamily,
                  color: AppColors.heading,
                ),
              ),

              const SizedBox(height: 6),

              const Text(
                'Discover and monitor coral reef locations',
                style: TextStyle(fontSize: 13, color: AppColors.text),
              ),

              const SizedBox(height: 18),

              // Map information card
              Container(
                padding: const EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: navy,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.water, color: AppColors.primary, size: 32),

                    const SizedBox(width: 12),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: const [
                          Text(
                            'Sri Lankan Coral Reefs',
                            style: TextStyle(
                              color: AppColors.heading,
                              fontFamily: AppTypography.headingFontFamily,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Explore important marine locations',
                            style: TextStyle(
                              color: AppColors.text,
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Text(
                      '${reefLocations.length} Sites',
                      style: const TextStyle(
                        color: AppColors.primary,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Interactive Sri Lanka map
              Container(
                decoration: BoxDecoration(
                  color: navy,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: AppColors.border),
                  boxShadow: [
                    BoxShadow(
                      color: AppColors.primary.withValues(alpha: 0.08),
                      blurRadius: 15,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(22),

                  // Artwork ratio: 928 / 1664
                  child: AspectRatio(
                    aspectRatio: 928 / 1664,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        final mapWidth = constraints.maxWidth;
                        final mapHeight = constraints.maxHeight;

                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            // Sri Lanka map background
                            Image.asset(
                              'assets/images/sri_lanka_map.png',
                              fit: BoxFit.fill,
                              errorBuilder: (context, error, stackTrace) {
                                return const Center(
                                  child: Text(
                                    'Map artwork not found',
                                    style: TextStyle(color: AppColors.heading),
                                  ),
                                );
                              },
                            ),

                            // Interactive reef indicators
                            ...reefLocations.map((reef) {
                              return Positioned(
                                left: mapWidth * reef.mapX - 17,
                                top: mapHeight * reef.mapY - 17,
                                child: GestureDetector(
                                  onTap: () => _openReef(context, reef),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      // Location indicator
                                      Container(
                                        width: 34,
                                        height: 34,
                                        decoration: BoxDecoration(
                                          color: teal,
                                          shape: BoxShape.circle,
                                          border: Border.all(
                                            color: AppColors.heading,
                                            width: 3,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: teal.withValues(
                                                alpha: 0.55,
                                              ),
                                              blurRadius: 10,
                                              spreadRadius: 2,
                                            ),
                                          ],
                                        ),
                                        child: const Icon(
                                          Icons.water,
                                          size: 17,
                                          color: AppColors.background,
                                        ),
                                      ),

                                      const SizedBox(height: 4),

                                      // Location name
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 7,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: navy.withValues(alpha: 0.92),
                                          borderRadius: BorderRadius.circular(
                                            8,
                                          ),
                                        ),
                                        child: Text(
                                          reef.name,
                                          style: const TextStyle(
                                            color: AppColors.heading,
                                            fontSize: 9,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            }),
                          ],
                        );
                      },
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),

              // Map legend
              Row(
                children: [
                  Container(
                    width: 12,
                    height: 12,
                    decoration: const BoxDecoration(
                      color: teal,
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 7),
                  const Text(
                    'Coral reef location',
                    style: TextStyle(fontSize: 12, color: AppColors.text),
                  ),
                  const Spacer(),
                  const Icon(Icons.touch_app_outlined, size: 17, color: teal),
                  const SizedBox(width: 5),
                  const Text(
                    'Tap a marker',
                    style: TextStyle(fontSize: 12, color: AppColors.text),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // Reef locations list
              const Text(
                'Monitored Locations',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  fontFamily: AppTypography.headingFontFamily,
                  color: AppColors.heading,
                ),
              ),

              const SizedBox(height: 12),

              ...reefLocations.map((reef) {
                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 10),
                  color: AppColors.card,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: const BorderSide(color: AppColors.border),
                  ),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: AppColors.background,
                      child: Icon(Icons.water, color: teal),
                    ),
                    title: Text(
                      reef.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: AppColors.heading,
                      ),
                    ),
                    subtitle: Text(reef.district),
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 15,
                      color: teal,
                    ),
                    onTap: () => _openReef(context, reef),
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
