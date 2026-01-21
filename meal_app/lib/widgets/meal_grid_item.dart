import 'package:flutter/material.dart';

import 'package:meal_app/models/meal.dart';

class MealGridItem extends StatelessWidget{
  const MealGridItem({super.key, required this.meals, required this.color, required this.onSelectMeal});

  final Meal meals;
  final Color color;
  final void Function() onSelectMeal;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onSelectMeal,
      splashColor: Theme.of(context).colorScheme.primary,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16),
          gradient: LinearGradient(
            colors: [
              color.withAlpha(200),
              color.withAlpha(90),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Text(
          meals.title,
          style: Theme.of(context).textTheme.titleLarge!.copyWith(
            color: Theme.of(context).colorScheme.onSurface,
          ),
        ),
      ),
    );
  }

}