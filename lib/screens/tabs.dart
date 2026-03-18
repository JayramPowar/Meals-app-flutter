import 'package:flutter/material.dart';
// import 'package:meals/data/dummy_data.dart';
// import 'package:meals/models/meal.dart';
import 'package:meals/screens/categories.dart';
import 'package:meals/screens/filters.dart';
import 'package:meals/screens/meals.dart';
import 'package:meals/widgets/main_drawer.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:meals/provider/meals_provider.dart';
import 'package:meals/provider/favorites_provider.dart';
import 'package:meals/provider/filters.provider.dart';

const kInitialFilters = {
  Filter.glutenFree: false,
  Filter.lactoseFree: false,
  Filter.vegetarian: false,
  Filter.vegan: false,
};

class Tabs extends ConsumerStatefulWidget {
  const Tabs({super.key});

  @override
  ConsumerState<Tabs> createState() {
    return _TabState();
  }
}

class _TabState extends ConsumerState<Tabs> {
  int _selectedPageIndex = 0;
  // final List<Meal> _favoriteMeals = [];
  // Map<Filter, bool> _selectedFilters = {...kInitialFilters};

 

  // void _toggleFavorite(Meal meal) {
  //   setState(() {
  //     if (_favoriteMeals.contains(meal)) {
  //       _favoriteMeals.remove(meal);
  //       _showInfoMsg("Removed from favorites");
  //     } else {
  //       _favoriteMeals.add(meal);
  //       _showInfoMsg("Added to favorites!");
  //     }
  //   });
  // }

  void _selectPage(int index) {
    setState(() {
      _selectedPageIndex = index;
    });
  }

  void _setScreen(String identifier) async {
    Navigator.of(context).pop();
    if (identifier == 'filters') {
      await Navigator.of(context).push<Map<Filter, bool>>(
        MaterialPageRoute(
          builder: (ctx) => FiltersPage(),
        ),
      );
      // Navigator.of(context).pushNamed('/filters');

      // print(result);
      // setState(() {
      //   _selectedFilters = result ?? kInitialFilters;
      // });
    }
  }

  @override
  Widget build(BuildContext context) {
    

    final availableMeals = ref.watch(filterMealsProvider);

    var activePageTitle = "Categories";
    Widget activePage = CategoriesPage(
      // onToggleFavorite: _toggleFavorite,
      availableMeals: availableMeals,
    );

    if (_selectedPageIndex == 1) {
      final favoriteMeals = ref.watch(favoritesProvider);
      activePage = MealsPage(
        meals: favoriteMeals,
        // onToggleFavorite: _toggleFavorite,
      );
      activePageTitle = "Your Favorites";
    }

    return Scaffold(
      backgroundColor: Colors.deepOrange[50],
      appBar: AppBar(title: Text(activePageTitle)),
      drawer: MainDrawer(onSelectScreen: _setScreen),
      body: activePage,
      bottomNavigationBar: BottomNavigationBar(
        onTap: _selectPage,
        currentIndex: _selectedPageIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.set_meal),
            label: "Category",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
        ],
      ),
    );
  }
}
