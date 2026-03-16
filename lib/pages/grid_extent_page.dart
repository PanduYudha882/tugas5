import 'package:flutter/material.dart';
import '../data/wisata_data.dart';
import '../widgets/grid_item.dart';

class GridExtentPage extends StatelessWidget {
  const GridExtentPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView.extent'),
        backgroundColor: Colors.teal[200],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.extent(
          maxCrossAxisExtent: 200,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 0.85,
          children: wisataList
              .map((wisata) => GridItem(wisata: wisata))
              .toList(),
        ),
      ),
    );
  }
}