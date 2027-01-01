import 'package:_01_recipe_app/recipe.dart';
import 'package:flutter/material.dart';

class RecipeDetailsScreen extends StatefulWidget {
  final Recipe recipe;
  final void Function(Recipe) favFunc;

  const RecipeDetailsScreen({
    super.key,
    required this.recipe,
    required this.favFunc,
  });

  @override
  State<RecipeDetailsScreen> createState() => _RecipeDetailsState();
}

class _RecipeDetailsState extends State<RecipeDetailsScreen> {
  bool isFav = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Recipe Details")),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(6, 12, 6, 40),
        child: Column(
          crossAxisAlignment: .start,
          spacing: 15,
          children: [
            SizedBox(
              width: double.infinity,
              child: Image.network(widget.recipe.imageUrl, fit: BoxFit.cover),
            ),
            Row(
              //mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  widget.recipe.name,
                  style: Theme.of(
                    context,
                  ).textTheme.titleLarge!.copyWith(fontWeight: FontWeight.bold),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {
                    widget.favFunc(widget.recipe);
                    setState(() {
                      isFav = widget.recipe.isFavorite;
                    });
                  },
                  icon: Icon(
                    Icons.favorite,
                    color: widget.recipe.isFavorite ? Colors.red : Colors.black,
                  ),
                ),
                Container(
                  padding: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: categoryColor(widget.recipe.category).withAlpha(120),
                    border: Border.all(
                      color: categoryColor(widget.recipe.category),
                      width: 3,
                    ),
                    borderRadius: BorderRadius.circular(30),
                  ),
                  child: Text(
                    widget.recipe.category.name,
                    style: Theme.of(context).textTheme.labelMedium!.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),

            Text(
              "Ingredients",
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w800),
            ),

            ...widget.recipe.ingredients.map(
              (ingr) => Row(
                spacing: 10,
                children: [
                  SizedBox(width: 20),
                  Container(
                    height: 8,
                    width: 8,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  Text(
                    ingr,
                    style: TextStyle(fontSize: 14, color: Colors.black),
                  ),
                ],
              ),
            ),
            Text(
              "Instructions",
              style: Theme.of(
                context,
              ).textTheme.titleMedium!.copyWith(fontWeight: FontWeight.w800),
            ),

            ...widget.recipe.instructions.map(
              (instr) => Row(
                spacing: 10,
                children: [
                  SizedBox(width: 20),
                  Container(
                    height: 8,
                    width: 8,
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  Text(
                    instr,
                    style: TextStyle(fontSize: 14, color: Colors.black),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Color categoryColor(Category cat) {
    return switch (cat) {
      Category.desserts => Colors.deepOrange,
      Category.sweets => Colors.pink,
      Category.spicy => Colors.brown,
    };
  }

  @override
  void initState() {
    super.initState();
    isFav = widget.recipe.isFavorite;
  }
}
