import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:meals/provider/favorites_provider.dart';

class MealDetailsPage extends ConsumerWidget {
  const MealDetailsPage({super.key, required this.meal});

  final Meal meal;
  // final void Function(Meal meal) onToggleFavorite;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favoriteMeals = ref.watch(favoritesProvider);

    final isFavorite = favoriteMeals.contains(meal);

    return Scaffold(
      backgroundColor: Colors.deepOrange[50],
      appBar: AppBar(
        title: Text(meal.title),
        actions: [
          IconButton(
            onPressed: () {
              final wasAdded = ref
                  .read(favoritesProvider.notifier)
                  .toggleFavoriteStatus(meal);

              ScaffoldMessenger.of(context).clearSnackBars();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    wasAdded
                        ? "Added to favorites!"
                        : "Removed from favorites!",
                  ),
                ),
              );

              // onToggleFavorite(meal);
            },
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 300),
              transitionBuilder: (child, animation) {

                //*Animate ONLY when adding to favorites
                if (isFavorite) {
                  return SlideTransition(
                    position: TweenSequence<Offset>([
                      TweenSequenceItem(
                        tween: Tween(
                          begin: Offset.zero,
                          end: const Offset(-0.05, 0),
                        ),
                        weight: 1,
                      ),
                      TweenSequenceItem(
                        tween: Tween(
                          begin: const Offset(-0.05, 0),
                          end: const Offset(0.05, 0),
                        ),
                        weight: 2,
                      ),
                      TweenSequenceItem(
                        tween: Tween(
                          begin: const Offset(0.05, 0),
                          end: Offset.zero,
                        ),
                        weight: 1,
                      ),
                    ]).animate(animation),
                    child: child,
                  );
                }

                //*No animation when removing from favorites
                return child;
              },
              child: Icon(
                isFavorite ? Icons.favorite : Icons.favorite_border,
                key: ValueKey(isFavorite),
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          
          //? Use ListView Widget to display all data left aligned
          // padding: const EdgeInsets.all(16),
          children: [
            Hero(
              tag: meal.id, //?Linked with the MealItem Hero tag
              child: Image.network(
                meal.imageUrl,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 14),

            Text(
              "Ingredients",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            for (final ingredient in meal.ingredients)
              Text(
                ingredient,
                style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                  color: Theme.of(context).colorScheme.onSurface,
                ),
              ),
            const SizedBox(height: 14),

            Text(
              "Steps",
              style: Theme.of(context).textTheme.titleLarge!.copyWith(
                color: Theme.of(context).colorScheme.primary,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),

            for (final step in meal.steps)
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 4,
                ),
                child: Text(
                  step,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                    color: Theme.of(context).colorScheme.onSurface,
                  ),
                ),
              ),
            const SizedBox(height: 14),
          ],
        ),
      ),
    );
  }
}
