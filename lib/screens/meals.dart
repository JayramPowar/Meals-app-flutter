import 'package:flutter/material.dart';
import 'package:meals/models/meal.dart';
import 'package:meals/screens/meal_details.dart';
import 'package:meals/widgets/meal_item.dart';

class MealsPage extends StatelessWidget {
  const MealsPage({super.key,  this.title, required this.meals});

  final String? title;
  final List<Meal> meals;
  // final void Function(Meal meal) onToggleFavorite;

  void selectMeal(Meal meal, BuildContext context) {
    Navigator.of(context).push(MaterialPageRoute(builder: (ctx) => MealDetailsPage(meal: meal)));
  }
 
  @override
  Widget build(context) {
    Widget content = Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'No meals found, add some!',
            style: Theme.of(context).textTheme.headlineLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            "Try selecting a different category",
            style: Theme.of(context).textTheme.bodyLarge!.copyWith(
              color: Theme.of(context).colorScheme.onSurface,
            ),
          ),
        ],
      ),
    );

    if (meals.isNotEmpty) {
      content = ListView.builder(
        itemCount: meals.length,
        itemBuilder: (context, index) {
          return MealItem(meal: meals[index],
          onSelectMeal: (meal){
            selectMeal(meal, context);
          });
        },
      );
    }

    if (title == null) {
      return content;
    }

    return Scaffold(
      backgroundColor: Colors.deepOrange[50],
      appBar: AppBar(title: Text(title!)),
      body: content,
    );
  }
}
