import 'package:flutter/material.dart';
import '../../../../../shared/constants/app_constants.dart';

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Bem-vindo ao CineSearch! 🎬',
          style: Theme.of(context).textTheme.headlineMedium,
        ),
        const SizedBox(height: AppConstants.smallPadding),
        Text(
          'Descubra os melhores filmes e explore o mundo do cinema.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
      ],
    );
  }
}
