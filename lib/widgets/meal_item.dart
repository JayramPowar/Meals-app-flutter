import 'package:meals/models/meal.dart';
import 'package:flutter/material.dart';
import 'package:meals/widgets/meal_item_trait.dart';
import 'package:transparent_image/transparent_image.dart';

class MealItem extends StatelessWidget {
  const MealItem({super.key, required this.meal, required this.onSelectMeal});

  final Meal meal;
  final void Function(Meal meal) onSelectMeal;

  //* To convert first letter of complexity type to uppercase 
  String get complexityText {
    return meal.complexity.name[0].toUpperCase() + meal.complexity.name.substring(1);
  }

  //* Similarly for affordability types\
  String get affordabilityText {
    return meal.affordability.name[0].toUpperCase() + meal.affordability.name.substring(1);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15)),
      clipBehavior: Clip.hardEdge,
      elevation: 4,
      child: InkWell(
        onTap: (){
          onSelectMeal(meal);
        },
        child: Stack(
          children: [
            Hero(
              tag: meal.id, //? A unique tag must be provided for the hero animation, typically the meal's ID
              child: FadeInImage(
                placeholder: MemoryImage(kTransparentImage), 
                image: NetworkImage(meal.imageUrl),
                fit:BoxFit.cover,
                height: 250,
                width: double.infinity,
                ),
            ),
              Positioned(
                bottom: 0,
                right: 0,
                left: 0,
                child: Container(
                color: Colors.black54,
                // height: 70,
                padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 32),
                child: Column(
                  children: [
                    Text(meal.title, maxLines: 2,textAlign: TextAlign.center,softWrap: true,overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 20, color: Colors.white,fontWeight: FontWeight.bold),),
                    const SizedBox(height: 4),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                         MealItemTrait(icon: Icons.schedule, label: '${meal.duration} min'),
                         const SizedBox(width: 12),
                         MealItemTrait(icon: Icons.work_outline, label: complexityText),
                         const SizedBox(width: 12),
                         MealItemTrait(icon: Icons.attach_money, label: affordabilityText),
                         
                      ],
                    )
                  ],
                ),
              ))
          ],
        ),
      ),

    ); 
  }
}
