import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:infertility_user_v1/screens/dashboard/widgets/recent_activity_list.dart';
import 'package:infertility_user_v1/screens/dashboard/widgets/stats_card.dart';
import 'package:infertility_user_v1/screens/dashboard/widgets/user_directory_table.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Determine screen width for responsive layout
    final width = MediaQuery.of(context).size.width;
    final bool isWide = width > 1200;

    return Column(
      children: [
        // Top Stats Row
        SizedBox(
          height: 160,
          child: Row(
            children: [
              Expanded(child: StatsCard(
                title: "Total Users", 
                value: "2,389,323", 
                subtitle: "+15% from last month", 
                icon: FontAwesomeIcons.users, 
                iconColor: AppTheme.secondaryColor
              )),
              const SizedBox(width: 24),
              Expanded(child: StatsCard(
                title: "Active Subscriptions", 
                value: "1,239,345", 
                subtitle: "+8% from last month", 
                icon: FontAwesomeIcons.fileInvoiceDollar, 
                iconColor: AppTheme.primaryColor
              )),
              const SizedBox(width: 24),
              Expanded(child: StatsCard(
                title: "User for Diet Plan", 
                value: "383,234", 
                subtitle: "3 new today", 
                icon: FontAwesomeIcons.heartPulse, 
                iconColor: AppTheme.accentColor
              )),
              const SizedBox(width: 24),
              Expanded(child: StatsCard(
                title: "Users active for Mental Health", 
                value: "982,469", 
                subtitle: "Requires immediate action", 
                icon: FontAwesomeIcons.brain, 
                iconColor: AppTheme.errorColor,
                isTrendPositive: false,
              )),
            ],
          ),
        ),

        const SizedBox(height: 32),

        // Main Content Area
        IntrinsicHeight( // Use IntrinsicHeight to make both columns equal height if possible, or use Flex
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Left: Directory
              Expanded(
                flex: 2,
                child: Column(
                  children: [
                    const UserDirectoryTable(),
                    const SizedBox(height: 24),
                    // Pagination Placeholder would go here
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                         const Text("Showing 1 to 5 of 10 results", style: TextStyle(color: Colors.grey, fontSize: 12)),
                         const SizedBox(width: 16),
                         IconButton(onPressed: (){}, icon: const Icon(Icons.chevron_left)),
                         Container(
                           padding: const EdgeInsets.all(8),
                           decoration: BoxDecoration(color: AppTheme.primaryColor, borderRadius: BorderRadius.circular(4)),
                           child: const Text("1", style: TextStyle(color: Colors.white)),
                         ),
                         IconButton(onPressed: (){}, icon: const Icon(Icons.chevron_right)),
                      ],
                    )
                  ],
                ),
              ),
              
              const SizedBox(width: 24),
              
              // Right: Activity & Quick Actions
              Expanded(
                flex: 1,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 500, // Fixed height for activity list scrolling
                      child: RecentActivityList(),
                    ),
                    const SizedBox(height: 24),
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(24),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text("Quick Actions", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                            const SizedBox(height: 4),
                            const Text("Perform common administrative tasks.", style: TextStyle(fontSize: 12, color: Colors.grey)),
                            const SizedBox(height: 16),
                            Row(
                              children: [
                                Expanded(child: OutlinedButton.icon(onPressed: (){}, icon: const Icon(Icons.person_add_alt), label: const Text("Approve Users"))),
                                const SizedBox(width: 12),
                                Expanded(child: OutlinedButton.icon(onPressed: (){}, icon: const Icon(Icons.shield), label: const Text("Permissions"))),
                              ],
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Expanded(child: OutlinedButton.icon(onPressed: (){}, icon: const Icon(Icons.mail), label: const Text("Broadcast"))),
                                const SizedBox(width: 12),
                                Expanded(child: OutlinedButton.icon(onPressed: (){}, icon: const Icon(Icons.settings), label: const Text("Sys Settings"))),
                              ],
                            )
                          ],
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}
