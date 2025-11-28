import 'package:flutter/material.dart';
import '../models/plats.dart';

class PlatCard extends StatelessWidget {
  final Plat plat;

  const PlatCard({Key? key, required this.plat}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(vertical: 8),
      child: Padding(
        padding: EdgeInsets.all(12),
        child: Row(
          children: [
            // Image du plat
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(8),
              ),
              child: Icon(Icons.fastfood, color: Colors.grey[600]),
            ),
            SizedBox(width: 12),
            
            // Informations du plat
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(plat.name, style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text(plat.description, style: TextStyle(color: Colors.grey[600])),
                  SizedBox(height: 8),
                  
                  // Badge de réduction
                  if (plat.discountPercentage != null)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.red,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        '-${plat.discountPercentage}%',
                        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                      ),
                    ),
                ],
              ),
            ),
            
            // Prix
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                if (plat.discountedPrice != null) ...[
                  Text('${plat.discountedPrice} DA', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.green)),
                  SizedBox(height: 4),
                  Text('${plat.originalPrice} DA', style: TextStyle(decoration: TextDecoration.lineThrough, color: Colors.grey)),
                ] else
                  Text('${plat.originalPrice} DA', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}