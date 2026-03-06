import 'package:flutter/material.dart';
import 'package:infertility_user_v1/screens/settings/widgets/configuration_activity_log_table.dart';
import 'package:infertility_user_v1/screens/settings/widgets/configuration_card.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class SubscriptionSettingsScreen extends StatelessWidget {
  const SubscriptionSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Top Row: Stats Cards (Summarized from design)
        Row(
          children: [
            _buildStatCard(context, "Total Premium Members", "12,345", Icons.group),
             const SizedBox(width: 24),
            _buildStatCard(context, "Total Councillor Minutes", "8,765", Icons.timer),
             const SizedBox(width: 24),
            _buildStatCard(context, "Total Doctor Appointments", "3,210", Icons.medical_services),
             const SizedBox(width: 24),
            _buildStatCard(context, "Active Diet Plans", "4,567", Icons.restaurant),
          ],
        ),
        
        const SizedBox(height: 32),
        const Align(alignment: Alignment.centerLeft, child: Text("Configure Subscription Costs", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
        const SizedBox(height: 16),

        // Config Cards Row
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(child: ConfigurationCard(
              title: "Premium Membership", 
              description: "Set annual and monthly costs for premium access.", 
              buttonText: "Save Changes", 
              buttonColor: AppTheme.accentColor,
              content: Column(
                children: [
                  _buildInputRow("Annual", "99.99", "INR/year"),
                  const SizedBox(height: 12),
                  _buildInputRow("Monthly", "9.99", "INR/month"),
                ],
              ),
            )),
             const SizedBox(width: 24),
            Expanded(child: ConfigurationCard(
              title: "Talk to Councillor", 
              description: "Set the per-minute cost for counseling sessions.", 
              buttonText: "Update Rate", 
              buttonColor: AppTheme.accentColor, // Using consistent action color
              content: Column(
                children: [
                 const Text("Cost Per Minute", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                 const SizedBox(height: 8),
                 _buildInputRow("\$ 1.50", "", "INR / min", isLabel: false),
                 const SizedBox(height: 12),
                 const Text("This rate applies to all minutes spent in a session.", style: TextStyle( fontSize: 11, color: Colors.grey)),
                ],
              ),
            )),
             const SizedBox(width: 24),
            Expanded(child: ConfigurationCard(
              title: "Doctors Appointment", 
              description: "Configure on-call doctor appointment rates.", 
              buttonText: "Save Rates", 
              buttonColor: AppTheme.accentColor,
              content: Column(
                children: [
                  const Text("Cost Per Appointment (30 mins)", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  _buildInputRow("\$ 45.00", "", "INR / slot", isLabel: false),
                  const SizedBox(height: 12),
                  DropdownButtonFormField(
                    value: "30 Minutes",
                    decoration: const InputDecoration(contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 0)),
                    items: const [DropdownMenuItem(value: "30 Minutes", child: Text("30 Minutes"))], 
                    onChanged: (v){}
                  )
                ],
              ),
            )),
             const SizedBox(width: 24),
             Expanded(child: ConfigurationCard(
              title: "Diet Plan", 
              description: "Adjust weekly and monthly subscription costs.", 
              buttonText: "Update Plans", 
              buttonColor: AppTheme.accentColor,
              content: Column(
                children: [
                  const Text("Weekly Plan Cost", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                  _buildInputRow("\$ 19.99", "", "INR / week", isLabel: false),
                   const SizedBox(height: 12),
                   _buildInputRow("\$ 69.99", "", "INR / month", isLabel: false),
                ],
              ),
            )),
          ],
        ),

        const SizedBox(height: 32),
        const ConfigurationActivityLogTable(),
      ],
    );
  }

  Widget _buildStatCard(BuildContext context, String title, String value, IconData icon) {
    return Expanded(
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Row(
            children: [
              Icon(icon, color: AppTheme.primaryColor, size: 30),
              const SizedBox(width: 16),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: TextStyle(fontSize: 12, color: Colors.grey[600])),
                  const SizedBox(height: 4),
                  Text(value, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInputRow(String label, String value, String unit, {bool isLabel = true}) {
    return Row(
      children: [
        if (isLabel) ...[
          SizedBox(width: 60, child: Text(label, style: const TextStyle(fontSize: 12))),
          const SizedBox(width: 8),
        ],
        Expanded(
          child: SizedBox(
            height: 36,
            child: TextField(
              controller: TextEditingController(text: value.isEmpty ? label : value), // Quick hack for default values
              style: const TextStyle(fontSize: 13),
              decoration: const InputDecoration(
                contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 0),
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(unit, style: const TextStyle(fontSize: 11, color: Colors.grey)),
      ],
    );
  }
}
