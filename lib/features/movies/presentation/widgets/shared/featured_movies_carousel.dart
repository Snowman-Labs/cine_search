import 'package:flutter/material.dart';
import '../../../../../shared/constants/app_constants.dart';
import '../../../../../shared/utils/responsive_utils.dart';
import '../../../../../core/domain/entities/movie.dart';

class FeaturedMoviesCarousel extends StatelessWidget {
  final List<Movie> movies;

  const FeaturedMoviesCarousel({super.key, required this.movies});

  @override
  Widget build(BuildContext context) {
    if (movies.isEmpty) return const SizedBox.shrink();

    // Use different layouts based on screen size
    if (ResponsiveUtils.isWeb(context)) {
      return _buildWebLayout(context);
    } else {
      return _buildMobileLayout(context);
    }
  }

  Widget _buildWebLayout(BuildContext context) {
    final screenWidth = ResponsiveUtils.getScreenWidth(context);
    
    // For very large screens, use a grid layout
    if (screenWidth > 1400) {
      return _buildLargeScreenGrid(context);
    }
    
    // For medium-large screens, use enhanced carousel
    return _buildEnhancedCarousel(context);
  }

  Widget _buildLargeScreenGrid(BuildContext context) {
    return SizedBox(
      height: 400,
      child: Row(
        children: [
          // Main featured movie (larger)
          Expanded(
            flex: 2,
            child: _buildMovieCard(context, movies.first, isMainCard: true),
          ),
          const SizedBox(width: AppConstants.largePadding),
          // Secondary movies grid
          Expanded(
            flex: 1,
            child: GridView.builder(
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: AppConstants.defaultPadding,
                mainAxisSpacing: AppConstants.defaultPadding,
                childAspectRatio: 1.5,
              ),
              itemCount: movies.skip(1).take(4).length,
              itemBuilder: (context, index) {
                return _buildMovieCard(context, movies[index + 1]);
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEnhancedCarousel(BuildContext context) {
    return SizedBox(
      height: 350,
      child: PageView.builder(
        controller: PageController(viewportFraction: 0.85),
        itemCount: movies.take(5).length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: AppConstants.defaultPadding),
            child: _buildMovieCard(context, movies[index], isMainCard: true),
          );
        },
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return SizedBox(
      height: 300,
      child: PageView.builder(
        itemCount: movies.take(5).length,
        itemBuilder: (context, index) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 4),
            child: _buildMovieCard(context, movies[index]),
          );
        },
      ),
    );
  }

  Widget _buildMovieCard(BuildContext context, Movie movie, {bool isMainCard = false}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        image: movie.backdropPath != null
            ? DecorationImage(
                image: NetworkImage(movie.fullBackdropUrl),
                fit: BoxFit.cover,
              )
            : null,
        color: movie.backdropPath == null 
            ? Theme.of(context).colorScheme.surface 
            : null,
      ),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.transparent,
              Colors.black.withValues(alpha: 0.7),
            ],
          ),
        ),
        padding: EdgeInsets.all(
          isMainCard ? AppConstants.largePadding : AppConstants.defaultPadding,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              movie.title,
              style: (isMainCard 
                  ? Theme.of(context).textTheme.headlineMedium 
                  : Theme.of(context).textTheme.titleLarge)?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
              maxLines: isMainCard ? 3 : 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: isMainCard ? AppConstants.defaultPadding : AppConstants.smallPadding),
            Row(
              children: [
                const Icon(
                  Icons.star,
                  color: Colors.amber,
                  size: 20,
                ),
                const SizedBox(width: 4),
                Text(
                  movie.voteAverage.toStringAsFixed(1),
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const Spacer(),
                Text(
                  movie.releaseDate.isNotEmpty 
                      ? movie.releaseDate.substring(0, 4)
                      : '',
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),
            if (isMainCard) ...[
              const SizedBox(height: AppConstants.smallPadding),
              Text(
                movie.overview,
                style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 14,
                ),
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ],
        ),
      ),
    );
  }
}
