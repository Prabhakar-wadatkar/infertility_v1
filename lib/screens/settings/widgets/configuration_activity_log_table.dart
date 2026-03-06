import 'package:flutter/material.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class ConfigurationActivityLogTable extends StatelessWidget {
  const ConfigurationActivityLogTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Recent Configuration Activity", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 24),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 1000), // Ensure it scrolls on small screens
                child: DataTable(
                   headingRowColor: WidgetStateProperty.all(Colors.transparent),
                   columnSpacing: 40,
                   horizontalMargin: 0,
                   columns: const [
                     DataColumn(label: Text('Action')),
                     DataColumn(label: Text('User')),
                     DataColumn(label: Text('Timestamp')),
                     DataColumn(label: Text('Details')),
                     DataColumn(label: Text('Actions')),
                   ],
                   rows: [
                     _buildRow(
                       "Updated Premium Membership Annual Cost", 
                       "Admin User", 
                       "2024-07-29 10:30 AM", 
                       "Changed from \$99.99 to \$109.99"
                     ),
                     _buildRow(
                       "Configured Diet Plan Monthly Cost", 
                       "Manager Sarah", 
                       "2024-07-28 02:15 PM", 
                       "Set monthly cost to \$69.99"
                     ),
                     _buildRow(
                       "Adjusted Councillor Per-Minute Rate", 
                       "Admin User", 
                       "2024-07-27 11:00 AM", 
                       "Changed from \$1.50 to \$1.75"
                     ),
                     _buildRow(
                       "New Doctor Appointment Rate Added", 
                       "Support Team", 
                       "2024-07-26 09:45 AM", 
                       "Added 30-minute slot for \$75.00"
                     ),
                   ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  DataRow _buildRow(String action, String user, String time, String details) {
    return DataRow(cells: [
      DataCell(Text(action, style: const TextStyle(fontWeight: FontWeight.w500))),
      DataCell(Text(user)),
      DataCell(Text(time, style: const TextStyle(color: Colors.grey))),
      DataCell(Text(details)),
      DataCell(Row(
        children: [
           IconButton(onPressed: (){}, icon: const Icon(Icons.edit, size: 18, color: Colors.grey)),
           IconButton(onPressed: (){}, icon: const Icon(Icons.delete, size: 18, color: AppTheme.errorColor)),
        ],
      )),
    ]);
  }
}
