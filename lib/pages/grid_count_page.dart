import 'package:flutter/material.dart';
import '../data/wisata_data.dart';
import '../widgets/grid_item.dart';

class GridCountPage extends StatelessWidget {
  const GridCountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView Count'),
        backgroundColor: Colors.red,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.count(
          crossAxisCount: 2,
          mainAxisSpacing: 10,
          crossAxisSpacing: 10,
          childAspectRatio: 1.5, 
          children: wisataList.map((wisata) {
            return GridItem(
              wisata: wisata,
              borderRadius: 8,
              color: Colors.red[200]!,
              textColor: Colors.white,
            );
          }).toList(),
        ),
      ),
    );
  }
}