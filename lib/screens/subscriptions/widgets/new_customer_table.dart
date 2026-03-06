import 'package:flutter/material.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class NewCustomerTable extends StatelessWidget {
  const NewCustomerTable({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text("New Customer Subscribed", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                TextButton(onPressed: (){}, child: const Text("View all"))
              ],
            ),
            const SizedBox(height: 16),
            const Divider(),
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _buildItem("Brian Harris", "BrianHarris@email.com", "(719) 814-1414"),
                _buildItem("Andrea Sanchez", "AndreaSanchez@email.com", "(303) 681-9258"),
                _buildItem("Ashley Davis", "AshleyDavis@email.com", "(615) 517-8251"),
                _buildItem("Richard Davis", "RichardDavis@email.com", "(918) 693-1836"),
                _buildItem("Pedro Moreno", "PedroMoreno@email.com", "(636) 594-2774"),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildItem(String name, String email, String phone) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: Colors.grey[200],
            child: Icon(Icons.person, color: Colors.grey[600], size: 20),
            // backgroundImage: const NetworkImage("https://i.pravatar.cc/150"), // Placeholder removed
            radius: 16,
          ),
          const SizedBox(width: 16),
          Expanded(child: Text(name, style: const TextStyle(fontWeight: FontWeight.w500))),
          Expanded(child: Text(email, style: const TextStyle(fontSize: 12, color: Colors.grey))),
          Text(phone, style: const TextStyle(fontSize: 12)),
          const SizedBox(width: 16),
          const Icon(Icons.edit, size: 16, color: Colors.grey),
        ],
      ),
    );
  }
}
