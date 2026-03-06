import 'package:flutter/material.dart';
import 'package:infertility_user_v1/layout/main_layout.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';
import 'package:infertility_user_v1/screens/dashboard/dashboard_screen.dart';
import 'package:infertility_user_v1/screens/subscriptions/subscriptions_screen.dart';
import 'package:infertility_user_v1/screens/profile/user_profile_screen.dart';
import 'package:infertility_user_v1/screens/settings/subscription_settings_screen.dart';
import 'package:infertility_user_v1/screens/content/content_management_screen.dart';

void main() {
  runApp(const HealthFlowAdminApp());
}

class HealthFlowAdminApp extends StatefulWidget {
  const HealthFlowAdminApp({super.key});

  @override
  State<HealthFlowAdminApp> createState() => _HealthFlowAdminAppState();
}

class _HealthFlowAdminAppState extends State<HealthFlowAdminApp> {
  int _selectedIndex = 0;

  Widget _getPage() {
    switch (_selectedIndex) {
      case 0:
        return const DashboardScreen();
      case 1:
        return const UserProfileScreen(); // Mapped to Users tab for demo
      case 2:
        return const SubscriptionsScreen();
      case 4:
        return const SubscriptionSettingsScreen();
      case 5:
        return const ContentManagementScreen();
      default:
        return Center(child: Text("Page Index: $_selectedIndex"));
    }
  }

  String _getTitle() {
    switch (_selectedIndex) {
      case 0: return 'Dashboard';
      case 1: return 'Users';
      case 2: return 'Subscriptions';
      case 3: return 'Reports';
      case 4: return 'Settings';
      case 5: return 'Content Management';
      default: return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HealthFlow Admin',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      home: MainLayout(
        title: _getTitle(),
        selectedIndex: _selectedIndex,
        onItemSelected: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        child: _getPage(),
      ),
    );
  }
}
