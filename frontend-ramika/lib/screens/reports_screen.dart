import 'package:material_ui/material_ui.dart';

import '../theme/app_theme.dart';
import '../widgets/app_header.dart';
import '../widgets/statistic_card.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  String selectedLocation = "Hikkaduwa Coral Reef";

  final List<String> locations = [
    "Hikkaduwa Coral Reef",
    "Pigeon Island",
    "Bar Reef",
  ];

  // Sample weekly temperature values
  final List<double> temperatures = [28.0, 28.3, 27.8, 28.5, 28.2, 28.9, 28.7];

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
                  // Page title
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 24, 20, 17),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Reports & Statistics",
                          style: TextStyle(
                            color: AppColors.heading,
                            fontFamily: AppTypography.headingFontFamily,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        SizedBox(height: 7),

                        Text(
                          "Monitor reef health and environmental conditions.",
                          style: TextStyle(
                            color: AppColors.secondary,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),

                  // Location selection
                  _locationSelector(),

                  // Environmental statistics
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 23, 20, 13),
                    child: const Text(
                      "Environmental Overview",
                      style: TextStyle(
                        color: AppColors.heading,
                        fontFamily: AppTypography.headingFontFamily,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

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
                          title: "Average Temperature",
                          value: "28.4°C",
                          subtitle: "Water temperature",
                          icon: Icons.thermostat,
                          iconColor: AppColors.accent,
                        ),

                        StatisticCard(
                          title: "Average pH",
                          value: "8.1",
                          subtitle: "Water acidity level",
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
                          subtitle: "Current monitoring status",
                          icon: Icons.favorite_outline,
                        ),
                      ],
                    ),
                  ),

                  // Weekly temperature chart
                  _temperatureChart(),

                  // Environmental insights
                  _environmentalInsights(),

                  // Monitoring summary
                  _monitoringSummary(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Reef location dropdown
  Widget _locationSelector() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),

      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.border),
      ),

      child: Row(
        children: [
          const Icon(
            Icons.location_on_outlined,
            color: AppColors.teal,
            size: 25,
          ),

          const SizedBox(width: 10),

          const Expanded(
            child: Text(
              "Monitoring Location",
              style: TextStyle(
                color: AppColors.heading,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: selectedLocation,
              dropdownColor: AppColors.card,

              items: locations.map((location) {
                return DropdownMenuItem(
                  value: location,
                  child: Text(location, style: const TextStyle(fontSize: 11)),
                );
              }).toList(),

              onChanged: (value) {
                if (value != null) {
                  setState(() {
                    selectedLocation = value;
                  });
                }
              },
            ),
          ),
        ],
      ),
    );
  }

  // Temperature chart container
  Widget _temperatureChart() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 24, 20, 0),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            "Temperature Monitoring",
            style: TextStyle(
              color: AppColors.heading,
              fontFamily: AppTypography.headingFontFamily,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 5),

          const Text(
            "Weekly water temperature readings",
            style: TextStyle(color: AppColors.secondary, fontSize: 11),
          ),

          const SizedBox(height: 18),

          const Row(
            children: [
              CircleAvatar(radius: 5, backgroundColor: AppColors.teal),

              SizedBox(width: 7),

              Text(
                "Temperature (°C)",
                style: TextStyle(color: AppColors.secondary, fontSize: 11),
              ),
            ],
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 190,
            width: double.infinity,
            child: CustomPaint(
              painter: TemperatureChartPainter(values: temperatures),
            ),
          ),

          const SizedBox(height: 12),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _DayLabel("Mon"),
              _DayLabel("Tue"),
              _DayLabel("Wed"),
              _DayLabel("Thu"),
              _DayLabel("Fri"),
              _DayLabel("Sat"),
              _DayLabel("Sun"),
            ],
          ),
        ],
      ),
    );
  }

  // Environmental insights card
  Widget _environmentalInsights() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.border),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Row(
            children: [
              Icon(Icons.insights_rounded, color: AppColors.teal),

              SizedBox(width: 9),

              Text(
                "Environmental Insights",
                style: TextStyle(
                  color: AppColors.heading,
                  fontFamily: AppTypography.headingFontFamily,
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          _insightRow("Maximum Temperature", "28.9°C"),
          _insightRow("Minimum Temperature", "27.8°C"),
          _insightRow("Average Temperature", "28.4°C"),
          _insightRow("Weekly Variation", "+0.3°C"),
        ],
      ),
    );
  }

  // Single insight row
  Widget _insightRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,

        children: [
          Text(
            title,
            style: const TextStyle(color: AppColors.secondary, fontSize: 12),
          ),

          Text(
            value,
            style: const TextStyle(
              color: AppColors.heading,
              fontFamily: AppTypography.headingFontFamily,
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // Monitoring summary
  Widget _monitoringSummary() {
    return Container(
      margin: const EdgeInsets.fromLTRB(20, 22, 20, 0),
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(17),
        border: Border.all(color: AppColors.border),
      ),

      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          Icon(Icons.check_circle_outline, color: AppColors.teal, size: 27),

          SizedBox(width: 12),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                Text(
                  "Monitoring Overview",
                  style: TextStyle(
                    color: AppColors.heading,
                    fontFamily: AppTypography.headingFontFamily,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 7),

                Text(
                  "The selected reef currently displays sample "
                  "environmental conditions. Continue regular "
                  "monitoring to identify changes.",
                  style: TextStyle(
                    color: AppColors.text,
                    fontSize: 12,
                    height: 1.6,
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

// Weekday label
class _DayLabel extends StatelessWidget {
  final String day;

  const _DayLabel(this.day);

  @override
  Widget build(BuildContext context) {
    return Text(
      day,
      style: const TextStyle(color: AppColors.secondary, fontSize: 10),
    );
  }
}

// Temperature graph painter
class TemperatureChartPainter extends CustomPainter {
  final List<double> values;

  TemperatureChartPainter({required this.values});

  @override
  void paint(Canvas canvas, Size size) {
    if (values.length < 2) return;

    const left = 32.0;
    const right = 8.0;
    const top = 10.0;
    const bottom = 10.0;

    const minValue = 27.0;
    const maxValue = 30.0;

    final chartWidth = size.width - left - right;
    final chartHeight = size.height - top - bottom;

    // Horizontal grid lines and labels
    final gridPaint = Paint()
      ..color = AppColors.border
      ..strokeWidth = 1;

    for (int i = 0; i <= 3; i++) {
      final y = top + (chartHeight / 3) * i;

      canvas.drawLine(
        Offset(left, y),
        Offset(size.width - right, y),
        gridPaint,
      );

      final label = TextPainter(
        text: TextSpan(
          text: "${30 - i}",
          style: const TextStyle(color: AppColors.secondary, fontSize: 9),
        ),
        textDirection: TextDirection.ltr,
      );

      label.layout();
      label.paint(canvas, Offset(0, y - 6));
    }

    // Convert temperature values into chart positions
    final points = <Offset>[];

    for (int i = 0; i < values.length; i++) {
      final x = left + (chartWidth / (values.length - 1)) * i;

      final y =
          top + ((maxValue - values[i]) / (maxValue - minValue)) * chartHeight;

      points.add(Offset(x, y));
    }

    // Draw line
    final linePath = Path()..moveTo(points.first.dx, points.first.dy);

    for (int i = 1; i < points.length; i++) {
      linePath.lineTo(points[i].dx, points[i].dy);
    }

    // Draw shaded area
    final areaPath = Path.from(linePath)
      ..lineTo(points.last.dx, top + chartHeight)
      ..lineTo(points.first.dx, top + chartHeight)
      ..close();

    final areaPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          AppColors.primary.withValues(alpha: 0.32),
          AppColors.primary.withValues(alpha: 0.02),
        ],
      ).createShader(Rect.fromLTWH(left, top, chartWidth, chartHeight));

    canvas.drawPath(areaPath, areaPaint);

    // Draw temperature line
    final linePaint = Paint()
      ..color = AppColors.primary
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(linePath, linePaint);

    // Draw data points
    for (final point in points) {
      canvas.drawCircle(point, 5, Paint()..color = AppColors.heading);

      canvas.drawCircle(point, 3.5, Paint()..color = AppColors.primary);
    }
  }

  @override
  bool shouldRepaint(covariant TemperatureChartPainter oldDelegate) {
    return oldDelegate.values != values;
  }
}
