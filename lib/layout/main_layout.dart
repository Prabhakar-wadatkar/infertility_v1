import 'package:flutter/material.dart';
import 'package:infertility_user_v1/layout/header.dart';
import 'package:infertility_user_v1/layout/sidebar.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class MainLayout extends StatefulWidget {
  final Widget child;
  final String title;
  final int selectedIndex;
  final Function(int) onItemSelected;

  const MainLayout({
    super.key, 
    required this.child, 
    required this.title,
    required this.selectedIndex,
    required this.onItemSelected,
  });

  @override
  State<MainLayout> createState() => _MainLayoutState();
}

class _MainLayoutState extends State<MainLayout> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      body: Row(
        children: [
          Sidebar(
            selectedIndex: widget.selectedIndex, 
            onItemSelected: widget.onItemSelected
          ),
          Expanded(
            child: Column(
              children: [
                Header(title: widget.title),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(32),
                    child: widget.child,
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
