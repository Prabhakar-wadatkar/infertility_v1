import 'package:flutter/material.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class ExpansionSection extends StatelessWidget {
  final String title;
  final IconData? icon;
  final Widget child;
  final bool initiallyExpanded;

  const ExpansionSection({
    super.key,
    required this.title,
    this.icon,
    required this.child,
    this.initiallyExpanded = false,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          initiallyExpanded: initiallyExpanded,
          title: Row(
            children: [
              if (icon != null) ...[
                Icon(icon, size: 18, color: AppTheme.accentColor),
                const SizedBox(width: 12),
              ],
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                  color: AppTheme.textColor,
                ),
              ),
            ],
          ),
          childrenPadding: const EdgeInsets.all(24),
          children: [
            child,
          ],
        ),
      ),
    );
  }
}
