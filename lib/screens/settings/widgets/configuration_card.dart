import 'package:flutter/material.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class ConfigurationCard extends StatelessWidget {
  final String title;
  final String description;
  final Widget content;
  final String buttonText;
  final Color buttonColor;

  const ConfigurationCard({
    super.key,
    required this.title,
    required this.description,
    required this.content,
    required this.buttonText,
    required this.buttonColor,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            const SizedBox(height: 8),
            Text(description, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
            const SizedBox(height: 24),
            Expanded(child: content),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: buttonColor,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                onPressed: () {},
                child: Text(buttonText),
              ),
            )
          ],
        ),
      ),
    );
  }
}
