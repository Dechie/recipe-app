List<Recipe> recipes = [
  Recipe(
    isFavorite: false,
    id: 1,
    name: 'Spicy Chicken Curry',
    category: Category.spicy,
    area: 'India',
    imageUrl:
        'https://media.gettyimages.com/id/1415994593/photo/chicken-curry.jpg',
    ingredients: ['chicken', 'onion', 'tomato', 'curry powder', 'chili'],
    instructions: [
      'Sauté the onion until soft.',
      'Add the chicken and brown it lightly.',
      'Stir in tomato, curry powder, and chili.',
      'Simmer until the chicken is fully cooked.',
    ],
  ),
  Recipe(
    isFavorite: false,
    id: 2,
    name: 'Chili Garlic Noodles',
    category: Category.spicy,
    area: 'China',
    imageUrl:
        'https://media.gettyimages.com/id/1153201469/photo/healthy-vegan-vietnamese-noodle-bowl.jpg',
    ingredients: ['noodles', 'garlic', 'chili oil', 'soy sauce', 'scallions'],
    instructions: [
      'Cook the noodles according to the package directions.',
      'Sauté garlic briefly in chili oil.',
      'Toss the noodles with garlic, chili oil, and soy sauce.',
      'Top with sliced scallions and serve.',
    ],
  ),
  Recipe(
    isFavorite: false,
    id: 3,
    name: 'Chocolate Chip Cookies',
    category: Category.sweets,
    area: 'United States',
    imageUrl:
        'https://media.gettyimages.com/id/905563616/photo/preparing-chocolate-chip-cookies.jpg',
    ingredients: ['flour', 'butter', 'brown sugar', 'egg', 'chocolate chips'],
    instructions: [
      'Cream the butter and brown sugar together.',
      'Mix in the egg, then stir in the flour.',
      'Fold in the chocolate chips.',
      'Bake spoonfuls of dough at 180°C until golden.',
    ],
  ),
  Recipe(
    isFavorite: false,
    id: 4,
    name: 'Baklava',
    category: Category.sweets,
    area: 'Turkey',
    imageUrl:
        'https://www.modernhoney.com/wp-content/uploads/2023/03/Baklava-8-crop-scaled.jpg',
    ingredients: ['phyllo pastry', 'walnuts', 'butter', 'sugar', 'honey'],
    instructions: [
      'Layer buttered phyllo sheets with chopped walnuts.',
      'Cut the layers into diamond shapes.',
      'Bake until golden and crisp.',
      'Pour warm honey syrup over the pastry and cool before serving.',
    ],
  ),
  Recipe(
    isFavorite: false,
    id: 5,
    name: 'Tiramisu',
    category: Category.desserts,
    area: 'Italy',
    imageUrl: 'https://media.gettyimages.com/id/123022785/photo/tiramisu.jpg',
    ingredients: [
      'ladyfingers',
      'espresso',
      'mascarpone',
      'sugar',
      'cocoa powder',
    ],
    instructions: [
      'Dip the ladyfingers briefly in espresso.',
      'Layer them with a mixture of mascarpone and sugar.',
      'Repeat the layers in a serving dish.',
      'Dust with cocoa powder and chill before serving.',
    ],
  ),
  Recipe(
    isFavorite: false,
    id: 6,
    name: 'Mango Pudding',
    category: Category.desserts,
    area: 'Hong Kong',
    imageUrl:
        'https://media.gettyimages.com/id/1253872991/photo/mango-pudding.jpg',
    ingredients: ['mango', 'milk', 'sugar', 'gelatin', 'water'],
    instructions: [
      'Blend the mango with milk and sugar.',
      'Dissolve the gelatin in warm water.',
      'Stir the gelatin mixture into the mango mixture.',
      'Pour into cups and chill until set.',
    ],
  ),
];

enum Category { spicy, sweets, desserts }

class Recipe {
  final int id;

  bool isFavorite;
  final String name;
  final Category category;
  final String area;
  final String imageUrl;
  final List<String> ingredients;
  final List<String> instructions;
  Recipe({
    required this.id,
    required this.name,
    required this.category,
    this.isFavorite = false,
    required this.area,
    required this.imageUrl,
    required this.ingredients,
    required this.instructions,
  });
}
