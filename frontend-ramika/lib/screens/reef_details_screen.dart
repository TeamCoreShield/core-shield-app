import 'package:material_ui/material_ui.dart';

import '../models/reef_location.dart';
import '../theme/app_theme.dart';

class ReefDetailsScreen extends StatelessWidget {
  final ReefLocation reef;
  final VoidCallback onViewReports;

  const ReefDetailsScreen({
    super.key,
    required this.reef,
    required this.onViewReports,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,

      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.heading,
        title: const Text('Reef Details'),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Reef location heading
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.card, AppColors.background],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.water, color: AppColors.primary, size: 35),

                  const SizedBox(height: 14),

                  Text(
                    reef.name,
                    style: const TextStyle(
                      color: AppColors.heading,
                      fontFamily: AppTypography.headingFontFamily,
                      fontSize: 25,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 6),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        color: AppColors.text,
                        size: 17,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        reef.district,
                        style: const TextStyle(
                          color: AppColors.text,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 22),

            const Text(
              'About this Reef',
              style: TextStyle(
                color: AppColors.heading,
                fontFamily: AppTypography.headingFontFamily,
                fontWeight: FontWeight.bold,
                fontSize: 19,
              ),
            ),

            const SizedBox(height: 9),

            Text(
              reef.description,
              style: const TextStyle(
                color: AppColors.text,
                height: 1.6,
                fontSize: 14,
              ),
            ),

            const SizedBox(height: 24),

            const Text(
              'Monitoring Overview',
              style: TextStyle(
                color: AppColors.heading,
                fontFamily: AppTypography.headingFontFamily,
                fontWeight: FontWeight.bold,
                fontSize: 19,
              ),
            ),

            const SizedBox(height: 6),

            const Text(
              'Illustrative prototype readings — not live sensor data',
              style: TextStyle(color: AppColors.text, fontSize: 11),
            ),

            const SizedBox(height: 14),

            // Monitoring measurements
            Row(
              children: [
                Expanded(
                  child: _measurementCard(
                    'Temperature',
                    reef.sampleTemperature,
                    Icons.thermostat,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _measurementCard(
                    'pH Level',
                    reef.samplePH,
                    Icons.science_outlined,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            _measurementCard(
              'Turbidity',
              reef.sampleTurbidity,
              Icons.water_drop_outlined,
            ),

            const SizedBox(height: 24),

            // Navigate to reports
            SizedBox(
              width: double.infinity,
              height: 52,
              child: ElevatedButton.icon(
                onPressed: onViewReports,
                icon: const Icon(Icons.analytics_outlined),
                label: const Text('View Monitoring Reports'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.background,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reusable monitoring measurement card
  Widget _measurementCard(String title, String value, IconData icon) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary, size: 23),
          const SizedBox(height: 12),
          Text(
            title,
            style: const TextStyle(color: AppColors.text, fontSize: 12),
          ),
          const SizedBox(height: 5),
          Text(
            value,
            style: const TextStyle(
              color: AppColors.heading,
              fontFamily: AppTypography.headingFontFamily,
              fontSize: 19,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
