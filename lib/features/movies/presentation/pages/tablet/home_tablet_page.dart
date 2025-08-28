import 'package:flutter/material.dart';
import '../../../../../shared/constants/app_constants.dart';
import '../../widgets/shared/welcome_section.dart';
import '../../widgets/shared/featured_section.dart';
import '../../widgets/tablet/categories_grid_tablet.dart';
import '../../layouts/responsive_layout.dart';

class HomeTabletPage extends StatelessWidget {
  const HomeTabletPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CineSearch'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              // TODO: Implement search functionality
            },
          ),
          IconButton(
            icon: const Icon(Icons.menu),
            onPressed: () {
              // TODO: Implement menu functionality
            },
          ),
        ],
      ),
      body: ResponsiveContainer(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: AppConstants.largePadding),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WelcomeSection(),
              SizedBox(height: AppConstants.largePadding * 1.5),
              FeaturedSection(),
              SizedBox(height: AppConstants.largePadding * 1.5),
              CategoriesGridTablet(),
            ],
          ),
        ),
      ),
    );
  }
}
