import 'package:flutter/material.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class UserDirectoryTable extends StatelessWidget {
  const UserDirectoryTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          // Integrating a cleaner responsive header
          LayoutBuilder(builder: (context, constraints) {
             return Padding(
               padding: const EdgeInsets.all(24.0),
               child: constraints.maxWidth < 600 
               ? Column(
                   crossAxisAlignment: CrossAxisAlignment.stretch,
                   children: [
                     const Text("User Directory", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                     const SizedBox(height: 4),
                     const Text("Latest registered users", style: TextStyle(fontSize: 12, color: Colors.grey)),
                     const SizedBox(height: 16),
                     TextField(
                        decoration: InputDecoration(
                          hintText: 'Search...,',
                          prefixIcon: const Icon(Icons.search, size: 16),
                          contentPadding: const EdgeInsets.only(top: 4),
                          fillColor: AppTheme.backgroundColor,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                        ),
                      ),
                      const SizedBox(height: 12),
                      ElevatedButton.icon(onPressed: (){}, icon: const Icon(Icons.add, size: 16), label: const Text("Add New User"))
                   ],
                 )
               : Row(
                  children: [
                    const Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("User Directory", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        SizedBox(height: 4),
                        Text("Latest registered users", style: TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                    const Spacer(),
                    SizedBox(
                      width: 200,
                      height: 40,
                      child: TextField(
                        decoration: InputDecoration(
                          hintText: 'Search users...',
                          prefixIcon: const Icon(Icons.search, size: 16),
                          contentPadding: const EdgeInsets.only(top: 4),
                          fillColor: AppTheme.backgroundColor,
                          border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide.none),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    ElevatedButton.icon(
                      onPressed: () {}, 
                      icon: const Icon(Icons.add, size: 16),
                      label: const Text("Add New User"),
                    )
                  ],
                ),
             );
          }),
          const Divider(height: 1),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              headingRowColor: WidgetStateProperty.all(Colors.transparent),
              columnSpacing: 24,
              horizontalMargin: 24,
              columns: const [
                DataColumn(label: SizedBox(width: 20)), // Checkbox placeholder
                DataColumn(label: Text('Name')),
                DataColumn(label: Text('User ID')),
                DataColumn(label: Text('Subscription')),
                DataColumn(label: Text('Doc Appointment')),
                DataColumn(label: Text('Status')),
                DataColumn(label: Text('Last Login')),
                DataColumn(label: Text('Diagnosis')),
              ],
              rows: [
                _buildRow('Sharmishtha', 'P001', 'Physician', 'Cardiology', 'Active', '2024-07-28', 'Ongoing', Colors.green),
                _buildRow('Bella Harris', 'N001', 'Nurse', 'Emergency', 'Active', '2024-07-27', 'Done', Colors.green),
                _buildRow('Chloe Stone', 'PA001', 'Patient', 'General Practice', 'Inactive', '2024-07-26', 'Done', Colors.orange),
                _buildRow('David Jones', 'S001', 'Specialist', 'Pediatrics', 'Active', '2024-07-28', 'Ongoing', Colors.green),
                _buildRow('Emma Olsen', 'PA002', 'Patient', 'Orthopedics', 'Inactive', '2024-07-20', 'Ongoing', Colors.orange),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  DataRow _buildRow(String name, String id, String sub, String doc, String status, String date, String diag, Color statusColor) {
    return DataRow(cells: [
      DataCell(Checkbox(value: false, onChanged: (v){})),
      DataCell(Row(
        children: [
          CircleAvatar(
            radius: 14, 
            backgroundColor: AppTheme.primaryColor.withOpacity(0.2), 
            child: Text(name[0], style: const TextStyle(fontSize: 12, color: AppTheme.primaryColor))
          ),
          const SizedBox(width: 12),
          Text(name, style: const TextStyle(fontWeight: FontWeight.w500, color: AppTheme.secondaryColor)),
        ],
      )),
      DataCell(Text(id)),
      DataCell(Text(sub)),
      DataCell(Text(doc)),
      DataCell(Container(
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
        decoration: BoxDecoration(color: statusColor.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
        child: Text(status, style: TextStyle(color: statusColor, fontSize: 11, fontWeight: FontWeight.bold)),
      )),
      DataCell(Text(date)),
      DataCell(Text(diag)),
    ]);
  }
}
