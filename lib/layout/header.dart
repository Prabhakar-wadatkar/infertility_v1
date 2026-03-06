import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class Header extends StatelessWidget {
  final String title;

  const Header({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 72,
      padding: const EdgeInsets.symmetric(horizontal: 32),
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: AppTheme.dividerColor)),
      ),
      child: Row(
        children: [
          // Breadcrumbs / Title
          Text(
            'HealthFlow Admin',
            style: TextStyle(
                color: Colors.grey[500], fontWeight: FontWeight.w500, fontSize: 14),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            child: Icon(Icons.chevron_right, size: 16, color: Colors.grey[400]),
          ),
          Text(
            title,
            style: const TextStyle(
                color: AppTheme.textColor, fontWeight: FontWeight.bold, fontSize: 16),
          ),
          
          const Spacer(),

          // Search Bar
          SizedBox(
            width: 300,
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search anything...',
                prefixIcon: Icon(Icons.search, color: Colors.grey[400], size: 20),
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 16),
                fillColor: AppTheme.backgroundColor,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(width: 24),
          
          // Notifications
          IconButton(
            onPressed: () {},
            icon: const Icon(FontAwesomeIcons.bell, size: 20),
            color: Colors.grey[600],
          ),
        ],
      ),
    );
  }
}
