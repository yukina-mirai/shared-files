//import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:meal_app/models/meal.dart';

class FavoriteMealsNotifier extends StateNotifier<List<Meal>> {
  FavoriteMealsNotifier() : super([]);
  
  bool toggleMealFavoriteStatus(Meal favMeal) {
    final mealIsFavorite = state.contains(favMeal);
    
    if (mealIsFavorite) {
      state = state.where((meal)=> meal.id != favMeal.id).toList();
      return false;
    } else {
      state = [...state, favMeal];
      return true;
    }
  }
}

final favoriteMealsProvider =
  StateNotifierProvider<FavoriteMealsNotifier,
  List<Meal>>((ref){
    return FavoriteMealsNotifier();
    });