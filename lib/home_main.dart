part of 'home.dart';

class MainWidget extends StatefulWidget {
  List<Recipe> favorites;
  final Function(Recipe) favFunc;
  MainWidget({super.key, required this.favorites, required this.favFunc});

  @override
  State<MainWidget> createState() => _MainWidgetState();
}

class _MainWidgetState extends State<MainWidget> {
  List<Recipe> filteredList = [];
  final filterCtrl = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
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
            child: filteredList.isEmpty
                ? Center(
                    child: SizedBox(
                      height: 150,
                      width: MediaQuery.of(context).size.width * 0.8,
                      child: Column(
                        spacing: 10,
                        children: [
                          Row(
                            spacing: 10,
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.dangerous,
                                color: Colors.grey,
                                size: 35,
                              ),
                              Text(
                                "Not Found",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 30,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                          Text(
                            "couldn't find the recipes you're looking for",
                            style: TextStyle(
                              fontWeight: FontWeight.w600,
                              color: Colors.grey,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                : GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: MediaQuery.of(context).size.width > 600
                          ? 4
                          : 2,
                      childAspectRatio: 0.75,
                    ),
                    itemBuilder: (ctx, index) => RecipeCard(
                      recipe: filteredList[index],
                      favFunc: widget.favFunc,
                    ),
                    itemCount: filteredList.length,
                  ),
          ),
        ],
      ),
    );
  }

  @override
  void initState() {
    super.initState();
    filteredList = recipes;
  }
}
