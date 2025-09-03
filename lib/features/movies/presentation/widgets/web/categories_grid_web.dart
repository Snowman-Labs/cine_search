import 'package:flutter/material.dart';
import '../../../../../shared/constants/app_constants.dart';

class CategoriesGridWeb extends StatelessWidget {
  const CategoriesGridWeb({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {
        'name': 'Populares',
        'icon': Icons.trending_up,
        'description': 'Os filmes mais assistidos do momento',
        'color': Colors.orange,
      },
      {
        'name': 'Mais Votados',
        'icon': Icons.star,
        'description': 'Filmes com as melhores avaliações dos usuários',
        'color': Colors.amber,
      },
      {
        'name': 'Em Cartaz',
        'icon': Icons.play_circle,
        'description': 'Filmes disponíveis nos cinemas agora',
        'color': Colors.green,
      },
      {
        'name': 'Em Breve',
        'icon': Icons.schedule,
        'description': 'Próximos lançamentos que você não pode perder',
        'color': Colors.blue,
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'Categorias',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            TextButton.icon(
              onPressed: () {
                // TODO: Navigate to all categories
              },
              icon: const Icon(Icons.arrow_forward),
              label: const Text('Ver todas'),
            ),
          ],
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        LayoutBuilder(
          builder: (context, constraints) {
            int crossAxisCount = _getCrossAxisCount(constraints.maxWidth);
            return GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: crossAxisCount,
                crossAxisSpacing: AppConstants.largePadding,
                mainAxisSpacing: AppConstants.largePadding,
                childAspectRatio: 1.1,
              ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
            final category = categories[index];
            return _CategoryCard(
              name: category['name'] as String,
              description: category['description'] as String,
              icon: category['icon'] as IconData,
              color: category['color'] as Color,
            );
          },
            );
          },
        ),
      ],
    );
  }

  int _getCrossAxisCount(double width) {
    if (width < 600) {
      return 1; // Mobile-like behavior
    } else if (width < 900) {
      return 2; // Small web/large tablet
    } else if (width < 1200) {
      return 3; // Medium web
    } else {
      return 4; // Large web
    }
  }
}

class _CategoryCard extends StatefulWidget {
  final String name;
  final String description;
  final IconData icon;
  final Color color;

  const _CategoryCard({
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
  });

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

class _CategoryCardState extends State<_CategoryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 1.05,
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeInOut,
    ));
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _animationController.forward(),
      onExit: (_) => _animationController.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (context, child) {
          return Transform.scale(
            scale: _scaleAnimation.value,
            child: Card(
              elevation: _scaleAnimation.value == 1.0 ? 4 : 8,
              child: InkWell(
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('${widget.name} - Em breve!'),
                      duration: const Duration(seconds: 2),
                    ),
                  );
                },
                borderRadius: BorderRadius.circular(AppConstants.borderRadius),
                child: Padding(
                  padding: const EdgeInsets.all(AppConstants.largePadding),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: widget.color.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(50),
                        ),
                        child: Icon(
                          widget.icon,
                          size: 48,
                          color: widget.color,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        widget.name,
                        style: Theme.of(context).textTheme.titleLarge,
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        widget.description,
                        style: Theme.of(context).textTheme.bodyMedium,
                        textAlign: TextAlign.center,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
