import 'package:flutter/material.dart';
import 'package:meals/data/dummy_data.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/widgets/category_grid_item.dart';
import 'package:meals/models/category.dart';

import 'meals.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key, required this.availableMeals});

  // final void Function(Meal meal) onToggleFavorite;
  final List<Meal> availableMeals;

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;

  @override
  initState() {
    super.initState();
    _animationController = AnimationController(
      vsync:
          this, //*this ensures that the animation is tied to this widget's lifecycle
      duration: const Duration(seconds: 1),
      lowerBound: 0,
      upperBound: 1,
    );

    _animationController.forward(); //* Start the animation
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _selectCategory(BuildContext context, Category category) {
    final filteredMeals = widget.availableMeals
        .where((meal) => meal.categories.contains(category.id))
        .toList();

    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (ctx) =>
            MealsPage(title: category.title, meals: filteredMeals),
      ),
    ); //* Navigator.push(context, route)
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animationController,
      child: GridView(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.5,
          mainAxisSpacing: 15,
          crossAxisSpacing: 15,
        ),
        children: [
          for (final category in availableCategories)
            CategoryGridItem(
              category: category,
              onSelectCategory: () {
                _selectCategory(context, category);
              },
            ),
        ],
      ),
      builder: (context, child) =>
          //? Alternative method -> Padding(padding: EdgeInsets.only(top: 100 - _animationController.value * 100),child: child,
          
          //*Explicit Animations
          // SlideTransition(
          //   position: Tween<Offset>(
          //     begin: const Offset(0, -1), // Start above the screen
          //     end: Offset.zero, // End at the original position
          //   ).animate(CurvedAnimation(
          //     parent: _animationController,
          //     curve: Curves.easeOut,
          //   )),
          //   child: child,
          // ));
          SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.5), 
              end: const Offset(0, 0),
            ).animate(
              CurvedAnimation(parent: _animationController, curve: Curves.easeOut)
            ),
            child: child,
          ),
    );
  }
}


