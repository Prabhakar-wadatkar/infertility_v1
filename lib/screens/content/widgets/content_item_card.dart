import 'package:flutter/material.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class ContentItemCard extends StatelessWidget {
  final String title;
  final String type; // e.g. "Banner", "Article"
  final String date;
  final String status; // "Published", "Draft"
  final IconData icon;

  const ContentItemCard({
    super.key,
    required this.title,
    required this.type,
    required this.date,
    required this.status,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final bool isPublished = status == "Published";
    
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Placeholder Image / Header
          Container(
            height: 140,
            width: double.infinity,
            color: Colors.grey[200],
            child: Icon(icon, size: 48, color: Colors.grey[400]),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: AppTheme.primaryColor.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(type, style: const TextStyle(fontSize: 10, color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                    ),
                    const Spacer(),
                    Container(
                      width: 8, height: 8,
                      decoration: BoxDecoration(
                        color: isPublished ? AppTheme.successColor : Colors.grey,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(status, style: TextStyle(fontSize: 11, color: isPublished ? AppTheme.successColor : Colors.grey)),
                  ],
                ),
                const SizedBox(height: 12),
                Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
                const SizedBox(height: 8),
                Text("Last updated: $date", style: const TextStyle(fontSize: 11, color: Colors.grey)),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(child: OutlinedButton(onPressed: (){}, style: OutlinedButton.styleFrom(minimumSize: const Size(0, 36)), child: const Text("Edit"))),
                    const SizedBox(width: 8),
                    IconButton(onPressed: (){}, icon: const Icon(Icons.more_vert, size: 18), splashRadius: 20),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
