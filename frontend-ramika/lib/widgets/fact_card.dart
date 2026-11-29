import 'package:material_ui/material_ui.dart';

import '../models/coral_fact.dart';
import '../theme/app_theme.dart';

class FactCard extends StatelessWidget {
  final CoralFact fact;
  final VoidCallback onTap;

  const FactCard({super.key, required this.fact, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(17),

      child: Container(
        margin: const EdgeInsets.only(bottom: 13),
        padding: const EdgeInsets.all(11),

        decoration: BoxDecoration(
          color: AppColors.card,
          border: Border.all(color: AppColors.border),
          borderRadius: BorderRadius.circular(17),
          boxShadow: [
            BoxShadow(
              color: AppColors.primary.withValues(alpha: 0.05),
              blurRadius: 18,
              offset: const Offset(0, 5),
            ),
          ],
        ),

        child: Row(
          children: [
            // Fact image
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.network(
                fact.image,
                width: 105,
                height: 105,
                fit: BoxFit.cover,

                errorBuilder: (_, _, _) {
                  return Container(
                    width: 105,
                    height: 105,
                    color: AppColors.lightAqua,
                    child: const Icon(
                      Icons.waves,
                      color: AppColors.teal,
                      size: 35,
                    ),
                  );
                },
              ),
            ),

            const SizedBox(width: 13),

            // Fact information
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    fact.category.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.teal,
                      fontSize: 9,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 0.7,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Text(
                    fact.title,
                    style: const TextStyle(
                      color: AppColors.heading,
                      fontFamily: AppTypography.headingFontFamily,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    fact.description,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppColors.text,
                      fontSize: 11,
                      height: 1.4,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Row(
                    children: [
                      Text(
                        "Read more",
                        style: TextStyle(
                          color: AppColors.accent,
                          fontSize: 11,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(width: 5),
                      Icon(
                        Icons.arrow_forward_rounded,
                        color: AppColors.accent,
                        size: 13,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
