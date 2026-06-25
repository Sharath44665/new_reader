import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<String> categories = const [
    "General",
    "Science and Tech",
    "Sports",
    "Business",
  ];

  final List<Icon> iconCategories = const [
    Icon(Icons.newspaper),
    Icon(Icons.science),
    Icon(Icons.sports_soccer),
    Icon(Icons.business),
  ];
  String selectedCategory = "General";
  bool loading = false;

  Future<void> beginLoad() async {
    setState(() {
      loading = true;
    });

    // try{
    //   category: selectedCategory,
    // }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("News Reader")),
      body: Column(
        children: [
          SizedBox(
            height: 52,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, idx) {
                final c = categories[idx];
                final myIcon = iconCategories[idx];
                final selected = c == selectedCategory;
                return ChoiceChip(
                  label: Text(c),
                  avatar: myIcon,
                  selected: selected,
                  onSelected: (_) {
                    if (selected) return;
                    setState(() {
                      selectedCategory = c;
                    });
                  },
                );
              },
              separatorBuilder: (_, _) => const SizedBox(width: 10),
              itemCount: categories.length,
            ),
          ),
        ],
      ),
    );
  }
}
