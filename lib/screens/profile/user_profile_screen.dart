import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:infertility_user_v1/screens/profile/widgets/basic_info_form.dart';
import 'package:infertility_user_v1/screens/profile/widgets/expansion_section.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class UserProfileScreen extends StatelessWidget {
  const UserProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header Name
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("User Profile: Sharmishtha", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            RichText(
              text: const TextSpan(
                text: "Body Type  ",
                style: TextStyle(color: Colors.grey),
                children: [
                  TextSpan(text: "Kapha", style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold))
                ]
              )
            )
          ],
        ),
        const SizedBox(height: 24),
        
        // Tabs
        Container(
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(8)),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            children: [
              _buildTab("Overview", false),
              _buildTab("Medical", true),
              _buildTab("Nutrition", false),
              _buildTab("Mental Health", false),
              _buildTab("Financial", false),
            ],
          ),
        ),
        const SizedBox(height: 24),

        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Left Column: User ID & Basic Info & Physical Details
            SizedBox(
              width: 320,
              child: Column(
                children: [
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text("User ID", style: TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 12),
                          Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(color: Colors.grey[100], borderRadius: BorderRadius.circular(4)),
                            child: const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text("Unique Identifier"),
                                Text("USER-7890123", style: TextStyle(color: AppTheme.primaryColor, fontWeight: FontWeight.bold)),
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  const BasicInformationForm(),
                  const SizedBox(height: 16),
                  // Physical Details Placeholder
                  const Card(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text("Physical Details (Weight, Blood Group...) Placeholder"),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(width: 24),

            // Right Column: Forms
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Appointment Documentation", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  
                  ExpansionSection(
                    title: "Appointment & Core Information", 
                    icon: FontAwesomeIcons.calendarCheck,
                    initiallyExpanded: true,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(child: _buildInput("Appointment Date", "July 16th, 2025", icon: Icons.calendar_today)),
                            const SizedBox(width: 24),
                            Expanded(child: _buildInput("Appointment Time", "Appointment Time", icon: null)),
                          ],
                        ),
                        const SizedBox(height: 16),
                        _buildInput("Ongoing Conditions", "Describe any current health issues...", maxLines: 3),
                        const SizedBox(height: 16),
                        _buildInput("Allergies", "List all known allergies...", maxLines: 2),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  ExpansionSection(
                    title: "Medical History", 
                    icon: FontAwesomeIcons.clockRotateLeft,
                    child: _buildInput("Family History", "Diabetes...", maxLines: 2),
                  ),
                  const SizedBox(height: 16),
                  ExpansionSection(
                    title: "Medication/supplements suggested", 
                    icon: FontAwesomeIcons.pills,
                    child: const Text("Medication form placeholder"),
                  ),
                  const SizedBox(height: 32),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      OutlinedButton.icon(onPressed: (){}, icon: const Icon(Icons.print), label: const Text("Print Summary")),
                      const SizedBox(width: 16),
                      ElevatedButton.icon(onPressed: (){}, icon: const Icon(Icons.check), label: const Text("Submit Appointment")),
                    ],
                  )
                ],
              ),
            )
          ],
        )
      ],
    ); 
  }

  Widget _buildTab(String title, bool isActive) {
    return Expanded(
      child: Container(
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 12),
        decoration: BoxDecoration(
          color: isActive ? Colors.grey[600] : Colors.transparent,
          borderRadius: BorderRadius.circular(6),
        ),
        child: Text(
          title,
          style: TextStyle(
            color: isActive ? Colors.white : Colors.grey,
            fontWeight: FontWeight.w600
          ),
        ),
      ),
    );
  }

  Widget _buildInput(String label, String hint, {int maxLines = 1, IconData? icon}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 13)),
        const SizedBox(height: 8),
        TextField(
          maxLines: maxLines,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: TextStyle(color: Colors.grey[400], fontSize: 13),
            prefixIcon: icon != null ? Icon(icon, size: 16, color: Colors.grey) : null,
          ),
        )
      ],
    );
  }
}
