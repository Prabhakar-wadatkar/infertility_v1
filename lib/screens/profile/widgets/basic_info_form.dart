import 'package:flutter/material.dart';

class BasicInformationForm extends StatelessWidget {
  const BasicInformationForm({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Basic Information", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            _buildRow("Name", "Eleanor Vance"),
            _buildRow("Email", "eleanor.vance@example.com"),
            _buildRow("Phone", "+1 (555) 123-4567"),
            _buildRow("Age", "34"),
            _buildRow("Gender", "Female"),
            _buildRow("Occupation", "Software Engineer"),
            _buildRow("Relationship", "Married"),
            _buildRow("Education", "Master's Degree, Computer Science"),
            _buildRow("Location", "San Francisco, CA"),
          ],
        ),
      ),
    );
  }

  Widget _buildRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 13)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
        ],
      ),
    );
  }
}
