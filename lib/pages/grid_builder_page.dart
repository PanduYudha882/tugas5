import 'package:flutter/material.dart';
import '../data/wisata_data.dart';
import '../widgets/grid_item.dart';

class GridBuilderPage extends StatelessWidget {
  const GridBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('GridView.builder')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: wisataList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.85,
          ),
          itemBuilder: (context, index) => GridItem(wisata: wisataList[index]),
        ),
      ),
    );
  }
}