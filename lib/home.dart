import 'package:_01_recipe_app/recipe.dart';
import 'package:_01_recipe_app/recipe_card.dart';
import 'package:flutter/material.dart';

part 'home_favorites.dart';
part 'home_main.dart';

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currentIndex = 0;
  List<Recipe> favorites = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SafeArea(
        child: IndexedStack(
          index: currentIndex,
          children: [
            MainWidget(favorites: favorites, favFunc: makeFavorite),
            Favorites(favorites: favorites),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        onTap: (idx) {
          setState(() {
            currentIndex = idx;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: "Favorites",
          ),
        ],
      ),
    );
  }

  void makeFavorite(Recipe recipe) {
    setState(() {
      if (!favorites.contains(recipe)) {
        favorites.add(recipe);
      } else {
        favorites.remove(recipe);
      }
      recipe.isFavorite = !recipe.isFavorite;
    });
  }
}
