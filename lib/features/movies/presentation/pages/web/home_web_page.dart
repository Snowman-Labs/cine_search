import 'package:flutter/material.dart';
import '../../../../../shared/constants/app_constants.dart';
import '../../widgets/shared/welcome_section.dart';
import '../../widgets/shared/featured_section.dart';
import '../../widgets/web/categories_grid_web.dart';
import '../../layouts/responsive_layout.dart';

class HomeWebPage extends StatelessWidget {
  const HomeWebPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('CineSearch'),
        centerTitle: false,
        actions: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: SizedBox(
              width: 300,
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Buscar filmes...',
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  contentPadding: const EdgeInsets.symmetric(vertical: 0),
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.account_circle),
            onPressed: () {
              // TODO: Implement profile functionality
            },
          ),
          const SizedBox(width: 16),
        ],
      ),
      body: ResponsiveContainer(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: AppConstants.largePadding * 2),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WelcomeSection(),
              SizedBox(height: AppConstants.largePadding * 2),
              FeaturedSection(),
              SizedBox(height: AppConstants.largePadding * 2),
              CategoriesGridWeb(),
            ],
          ),
        ),
      ),
    );
  }
}
