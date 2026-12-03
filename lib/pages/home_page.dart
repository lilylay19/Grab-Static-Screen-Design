import 'package:flutter/material.dart';

import '../widgets/home_header.dart';
import '../widgets/service_grid.dart';
import '../widgets/quick_actions.dart';
import '../widgets/section_carousel.dart';
import '../widgets/food_card.dart';
import '../widgets/bottom_nav.dart';
import '../widgets/basket_button.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: SafeArea(
        bottom: false,
        child: Stack(
          children: [
            Column(
              children: [
                const HomeHeader(),

                Expanded(
                  child: SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        ServiceGrid(),
                        QuickActions(),
                        SectionCarousel(),
                        FoodCardSection(),
                        SizedBox(height: 90),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            const BasketButton(),
          ],
        ),
      ),

      bottomNavigationBar: const BottomNav(),
    );
  }
}