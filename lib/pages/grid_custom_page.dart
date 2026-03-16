import 'package:flutter/material.dart';
import '../data/wisata_data.dart';
import '../widgets/grid_item.dart';

class GridCustomPage extends StatelessWidget {
  const GridCustomPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('GridView.custom'),
        backgroundColor: Colors.teal[100],
        foregroundColor: Colors.black87,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.custom(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          childrenDelegate: SliverChildBuilderDelegate(
            (context, index) =>
                GridItem(wisata: wisataList[index % wisataList.length]),
            childCount: wisataList.length,
          ),
        ),
      ),
    );
  }
}