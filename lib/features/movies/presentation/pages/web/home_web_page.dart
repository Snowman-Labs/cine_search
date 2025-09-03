import 'package:flutter/material.dart';
import '../../../../../shared/utils/responsive_utils.dart';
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
          Flexible(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  minWidth: 200,
                  maxWidth: 400,
                ),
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
          padding: EdgeInsets.symmetric(
            vertical: ResponsiveUtils.getVerticalSpacing(context),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const WelcomeSection(),
              SizedBox(height: ResponsiveUtils.getSectionSpacing(context)),
              const FeaturedSection(),
              SizedBox(height: ResponsiveUtils.getSectionSpacing(context)),
              const CategoriesGridWeb(),
            ],
          ),
        ),
      ),
    );
  }
}
