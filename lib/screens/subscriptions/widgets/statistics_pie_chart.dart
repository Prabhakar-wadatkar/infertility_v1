import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class StatisticsPieChart extends StatelessWidget {
  const StatisticsPieChart({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("Statistics", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: (){}, child: const Text("View all"))
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 200,
              child: PieChart(
                PieChartData(
                  sectionsSpace: 0,
                  centerSpaceRadius: 60,
                  sections: [
                    PieChartSectionData(
                      color: AppTheme.primaryColor,
                      value: 65,
                      title: '',
                      radius: 30,
                    ),
                    PieChartSectionData(
                      color: AppTheme.successColor,
                      value: 20,
                      title: '',
                      radius: 30,
                    ),
                    PieChartSectionData(
                      color: AppTheme.accentColor,
                      value: 15,
                      title: '',
                      radius: 30,
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 24),
             Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                _buildLegend(AppTheme.primaryColor, "Old user"),
                _buildLegend(AppTheme.accentColor, "New User"),
                _buildLegend(AppTheme.successColor, "Referral"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLegend(Color color, String text) {
    return Row(
      children: [
        Container(width: 10, height: 10, decoration: BoxDecoration(color: color, shape: BoxShape.circle)),
        const SizedBox(width: 8),
        Text(text, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}
