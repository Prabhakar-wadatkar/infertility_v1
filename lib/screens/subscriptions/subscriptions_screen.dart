import 'package:flutter/material.dart';
import 'package:infertility_user_v1/screens/subscriptions/widgets/analysis_bar_chart.dart';
import 'package:infertility_user_v1/screens/subscriptions/widgets/new_customer_table.dart';
import 'package:infertility_user_v1/screens/subscriptions/widgets/statistics_pie_chart.dart';
import 'package:infertility_user_v1/screens/subscriptions/widgets/subscription_overview_card.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class SubscriptionsScreen extends StatelessWidget {
  const SubscriptionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Overview Cards match "Subscription type monthly" header 
        Row(
          children: [
            Expanded(child: SubscriptionOverviewCard(
              title: "Subscription", 
              value: "\$500,000", 
              percentage: 20, 
              color: AppTheme.primaryColor
            )),
            const SizedBox(width: 24),
            Expanded(child: SubscriptionOverviewCard(
              title: "Diet Plan", 
              value: "\$100,000", 
              percentage: 70, 
              color: AppTheme.accentColor
            )),
             const SizedBox(width: 24),
            Expanded(child: SubscriptionOverviewCard(
              title: "Talk to Aavie", 
              value: "\$50,000", 
              percentage: 55, 
              color: AppTheme.successColor
            )),
             const SizedBox(width: 24),
            Expanded(child: SubscriptionOverviewCard(
              title: "Talk to Aavie", 
              value: "\$50,000", 
              percentage: 55, 
              color: AppTheme.secondaryColor
            )),
          ],
        ),

        const SizedBox(height: 32),

        // Analysis Chart
        const AnalysisBarChart(),

        const SizedBox(height: 32),

        // Bottom Row
        const Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(flex: 1, child: StatisticsPieChart()),
            SizedBox(width: 32),
            Expanded(flex: 2, child: NewCustomerTable()),
          ],
        )
      ],
    );
  }
}
