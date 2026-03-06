import 'package:flutter/material.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class SubscriptionOverviewCard extends StatelessWidget {
  final String title;
  final String value;
  final int percentage;
  final Color color;

  const SubscriptionOverviewCard({
    super.key, 
    required this.title, 
    required this.value, 
    required this.percentage,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: color.withOpacity(0.05), // Very light tinted background
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
              ],
            ),
            SizedBox(
              height: 60,
              width: 60,
              child: Stack(
                children: [
                  Center(child: Text("$percentage%", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold))),
                  CircularProgressIndicator(
                    value: percentage / 100,
                    strokeWidth: 8,
                    backgroundColor: Colors.white,
                    color: color,
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
