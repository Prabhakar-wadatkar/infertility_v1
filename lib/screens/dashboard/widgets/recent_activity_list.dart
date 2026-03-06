import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class RecentActivityList extends StatelessWidget {
  const RecentActivityList({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Recent Activity", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            const Text("Latest events in the health tech platform.", style: TextStyle(fontSize: 12, color: Colors.grey)),
            const SizedBox(height: 24),
            Expanded(
              child: ListView(
                children: [
                  _buildActivityItem(
                    "Dr. Adam Davis updated patient record for Chloe Stone.",
                    "2 hours ago",
                    FontAwesomeIcons.solidCircleCheck,
                    AppTheme.secondaryColor
                  ),
                  _buildActivityItem(
                    "New patient registration: Grace Lee.",
                    "5 hours ago",
                    FontAwesomeIcons.userPlus,
                    AppTheme.accentColor
                  ),
                  _buildActivityItem(
                    "Nurse Bella Harris completed a virtual consultation.",
                    "yesterday",
                    FontAwesomeIcons.suitcaseMedical,
                    AppTheme.successColor
                  ),
                  _buildActivityItem(
                    "Critical health alert for Ivy Rogers.",
                    "yesterday",
                    FontAwesomeIcons.triangleExclamation,
                    AppTheme.errorColor
                  ),
                  _buildActivityItem(
                    "Emma Olsen (Patient) requested a new appointment.",
                    "2 days ago",
                    FontAwesomeIcons.clock,
                    AppTheme.secondaryColor
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActivityItem(String title, String time, IconData icon, Color color) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, size: 16, color: color),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)),
                const SizedBox(height: 4),
                Text(time, style: const TextStyle(fontSize: 11, color: Colors.grey)),
              ],
            ),
          )
        ],
      ),
    );
  }
}
