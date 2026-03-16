import 'package:flutter/material.dart';
import 'grid_count_page.dart';
import 'grid_builder_page.dart';
import 'grid_extent_page.dart';
import 'grid_custom_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> menu = [
  {
    'title': 'Wisata Populer',
    'page': const GridCountPage(),
    'color': Colors.red
  },
  {
    'title': 'Destinasi Favorit',
    'page': const GridBuilderPage(),
    'color': Colors.orange
  },
  {
    'title': 'Wisata Alam Indonesia',
    'page': const GridExtentPage(),
    'color': Colors.green
  },
  {
    'title': 'Surga Wisata Nusantara',
    'page': const GridCustomPage(),
    'color': Colors.blue
  },

    ];

    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        title: const Text('Galeri Wisata Indonesia'),
        centerTitle: true,
        backgroundColor: Colors.teal[700],
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: menu.map((item) {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: SizedBox(
                width: 200,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: item['color'],
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (_) => item['page']),
                    );
                  },
                  child: Text(
                    item['title'],
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}