import 'package:flutter/material.dart';
import '../data/wisata_data.dart';

class GridItem extends StatelessWidget {
  final Wisata wisata;
  final double borderRadius;
  final Color color;
  final Color textColor;

  const GridItem({
    super.key,
    required this.wisata,
    this.borderRadius = 12,
    this.color = Colors.blue,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      elevation: 4,
      clipBehavior: Clip.antiAlias,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.network(
            wisata.gambar,
            fit: BoxFit.cover,
            color: Colors.black.withOpacity(0.2),
            colorBlendMode: BlendMode.darken,
          ),
          Center(
            child: Text(
              wisata.nama,
              style: TextStyle(
                color: textColor,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}