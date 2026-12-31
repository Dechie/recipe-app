import 'package:_01_recipe_app/recipe.dart';
import 'package:_01_recipe_app/recipe_card.dart';
import 'package:flutter/material.dart';

class MyHomePage extends StatefulWidget {
  final String title;
  const MyHomePage({super.key, required this.title});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final filterCtrl = TextEditingController();
  List<Recipe> filteredList = [];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: SizedBox(
        child: Column(
          children: [
            Expanded(
              child: TextField(
                controller: filterCtrl,
                onChanged: (value) {
                  value = value.trim();
                  setState(() {
                    filteredList = recipes
                        .where((rcp) => rcp.name.startsWith(value))
                        .toList();
                  });
                },
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                  ),
                  suffix: IconButton(
                    onPressed: () {
                      filterCtrl.clear();
                      setState(() {
                        filteredList = recipes;
                      });
                    },
                    icon: Icon(Icons.close),
                  ),
                ),
              ),
            ),
            Expanded(
              flex: 11,
              child: GridView.builder(
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: MediaQuery.of(context).size.width > 600
                      ? 4
                      : 2,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (ctx, index) =>
                    RecipeCard(recipe: filteredList[index]),
                itemCount: filteredList.length,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    filteredList = recipes;
  }
}
