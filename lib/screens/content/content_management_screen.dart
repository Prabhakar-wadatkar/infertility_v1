import 'package:flutter/material.dart';
import 'package:infertility_user_v1/screens/content/widgets/content_item_card.dart';
import 'package:infertility_user_v1/theme/app_theme.dart';

class ContentManagementScreen extends StatelessWidget {
  const ContentManagementScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text("Homepage Content Management", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            ElevatedButton.icon(
              onPressed: () {}, 
              icon: const Icon(Icons.add), 
              label: const Text("Add New Content")
            ),
          ],
        ),
        const SizedBox(height: 32),
        
        // Sections
        const Text("Featured Banners", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        LayoutBuilder(builder: (context, constraints) {
          final double cardWidth = 300;
          final int crossAxisCount = (constraints.maxWidth / cardWidth).floor().clamp(1, 4);
          
          return GridView.count(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: 0.8,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
              ContentItemCard(
                title: "Summer Health Tips: Staying Hydrated", 
                type: "Banner", 
                date: "2024-07-28", 
                status: "Published", 
                icon: Icons.image
              ),
              ContentItemCard(
                title: "New Yoga Classes Available", 
                type: "Banner", 
                date: "2024-07-25", 
                status: "Published", 
                 icon: Icons.self_improvement
              ),
              ContentItemCard(
                title: "Premium Plan Discount", 
                type: "Promo", 
                date: "2024-07-20", 
                status: "Draft", 
                 icon: Icons.local_offer
              ),
            ],
          );
        }),

        const SizedBox(height: 32),
        const Divider(),
        const SizedBox(height: 32),

        const Text("Latest Articles", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        LayoutBuilder(builder: (context, constraints) {
          final double cardWidth = 300;
          final int crossAxisCount = (constraints.maxWidth / cardWidth).floor().clamp(1, 4);
          
          return GridView.count(
            crossAxisCount: crossAxisCount,
            crossAxisSpacing: 24,
            mainAxisSpacing: 24,
            childAspectRatio: 0.8,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: const [
               ContentItemCard(
                title: "Understanding Gut Health", 
                type: "Article", 
                date: "2024-07-28", 
                status: "Published", 
                icon: Icons.article
              ),
              ContentItemCard(
                title: "The Benefits of Meditation", 
                type: "Article", 
                date: "2024-07-26", 
                status: "Published", 
                 icon: Icons.article
              ),
              ContentItemCard(
                title: "Healthy Recipes for Breakfast", 
                type: "Article", 
                date: "2024-07-20", 
                status: "Draft", 
                 icon: Icons.restaurant_menu
              ),
               ContentItemCard(
                title: "Mental Health Awareness", 
                type: "Article", 
                date: "2024-07-15", 
                status: "Archived", 
                 icon: Icons.psychology
              ),
            ],
          );
        }),
      ],
    );
  }
}
