import 'package:flutter/material.dart';
import '../../../../../shared/constants/app_constants.dart';
import '../../widgets/shared/welcome_section.dart';
import '../../widgets/shared/featured_section.dart';
import '../../widgets/mobile/categories_grid_mobile.dart';

class HomeMobilePage extends StatelessWidget {
  const HomeMobilePage({super.key});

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
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppConstants.defaultPadding),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WelcomeSection(),
              SizedBox(height: AppConstants.largePadding),
              FeaturedSection(),
              SizedBox(height: AppConstants.largePadding),
              CategoriesGridMobile(),
            ],
          ),
        ),
      ),
    );
  }
}
