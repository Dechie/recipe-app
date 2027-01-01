part of 'home.dart';

class Favorites extends StatefulWidget {
  List<Recipe> favorites;
  //final void Function(Recipe) favFunc;
  Favorites({super.key, required this.favorites});

  @override
  State<Favorites> createState() => _FavoritesState();
}

class _FavoritesState extends State<Favorites> {
  @override
  Widget build(BuildContext context) {
    List favs = widget.favorites;
    return ListView.separated(
      itemBuilder: (ctx, index) => Card(
        child: ListTile(
          leading: Image.network(favs[index].imageUrl),
          title: Text(favs[index].name),
        ),
      ),
      itemCount: favs.length,
      separatorBuilder: (_, _) => SizedBox(height: 14),
    );
  }
}
