import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class AnalysisBarChart extends StatelessWidget {
  const AnalysisBarChart({super.key});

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
                const Text("Analysis", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: (){}, child: const Text("View all"))
              ],
            ),
            const SizedBox(height: 16),
            // Legends
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildLegend(AppTheme.primaryColor, "Label 1"),
                const SizedBox(width: 16),
                _buildLegend(AppTheme.accentColor, "Label 2"),
                const SizedBox(width: 16),
                _buildLegend(AppTheme.successColor, "Label 3"),
                 const SizedBox(width: 16),
                _buildLegend(Colors.purple, "Label 4"),
              ],
            ),
            const SizedBox(height: 32),
            SizedBox(
              height: 300,
              child: BarChart(
                BarChartData(
                  alignment: BarChartAlignment.spaceAround,
                  barTouchData: BarTouchData(
                    enabled: false,
                  ),
                  titlesData: FlTitlesData(
                    show: true,
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        getTitlesWidget: (value, meta) =>  const Padding(padding: EdgeInsets.only(top:8), child: Text("Bottom")),
                        reservedSize: 30,
                      )
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        reservedSize: 40,
                        getTitlesWidget: (value, meta) {
                          return Text("Cat ${value.toInt()}"); // Simple Category labels
                        },
                      ),
                    ),
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                  ),
                  gridData: const FlGridData(show: false),
                  borderData: FlBorderData(show: false),
                  // Mock Data for Horizontal Stacked Bars is tricky in standard FL Chart vertical mode
                  // So we will implement Vertical Stacked Bars as a proxy for the design, 
                  // or we can use RotatedBox if strictly needed. 
                  // For simplicity in this V1, we will use Standard Vertical Stacked Bars.
                  barGroups: [
                    _makeGroupData(0, 500, 300, 200),
                    _makeGroupData(1, 400, 400, 100),
                    _makeGroupData(2, 600, 200, 300),
                    _makeGroupData(3, 300, 500, 200),
                    _makeGroupData(4, 200, 600, 200),
                  ], 
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  BarChartGroupData _makeGroupData(int x, double y1, double y2, double y3) {
    return BarChartGroupData(
      x: x,
      barRods: [
        BarChartRodData(
          toY: y1 + y2 + y3,
          width: 20,
          borderRadius: BorderRadius.circular(4),
          color: Colors.transparent, // Wrapper
          rodStackItems: [
            BarChartRodStackItem(0, y1, AppTheme.primaryColor),
            BarChartRodStackItem(y1, y1 + y2, AppTheme.accentColor),
            BarChartRodStackItem(y1 + y2, y1 + y2 + y3, AppTheme.successColor),
          ],
        ),
      ],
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
