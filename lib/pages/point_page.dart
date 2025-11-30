import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/points_service.dart';

class PointsPage extends StatelessWidget {
  const PointsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final pointsService = Provider.of<PointsService>(context);
    final points = pointsService.points;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // ▬▬▬▬▬▬▬▬▬▬ HEADER GRADIENT ▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬
          Container(
            width: double.infinity,
            padding: const EdgeInsets.only(top: 60, bottom: 40),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Color(0xFFFF8A80), Color(0xFFFF6F60)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
            child: Column(
              children: [
                const Text(
                  "Mes Points",
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 20),

                // ● Cercle des points cumulés
                SizedBox(
                  height: 120,
                  width: 120,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CircularProgressIndicator(
                        value: points > 15 ? 1 : points / 15,
                        strokeWidth: 10,
                        backgroundColor: Colors.white38,
                        valueColor:
                            const AlwaysStoppedAnimation<Color>(Colors.white),
                      ),
                      Text(
                        "$points pts",
                        style: const TextStyle(
                          fontSize: 22,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 10),
                const Text(
                  "Points cumulés",
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
              ],
            ),
          ),

          // ▬▬▬▬▬▬▬▬▬▬ BODY BLANC AVEC OFFRES ▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: ListView(
                children: [
                  _offerCard(
                    context: context,
                    title: "Boisson gratuite chez Café Aroma",
                    required: 3,
                    current: points,
                    color: Colors.green,
                    onTap: () =>
                        _useOffer(context, pointsService, 3, "Café Aroma"),
                  ),
                  const SizedBox(height: 20),

                  _offerCard(
                    context: context,
                    title: "Menu étudiant offert chez Burger Street",
                    required: 10,
                    current: points,
                    color: Colors.deepOrange,
                    onTap: () => _useOffer(
                        context, pointsService, 10, "Burger Street"),
                  ),
                  const SizedBox(height: 20),

                  _offerCard(
                    context: context,
                    title: "Dessert offert chez Walcake",
                    required: 15,
                    current: points,
                    color: Colors.redAccent,
                    onTap: () =>
                        _useOffer(context, pointsService, 15, "Walcake"),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ▬▬▬▬▬▬▬▬▬▬ WIDGET D’UNE CARTE D’OFFRE ▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬
  Widget _offerCard({
    required BuildContext context,
    required String title,
    required int required,
    required int current,
    required Color color,
    required VoidCallback onTap,
  }) {
    bool available = current >= required;

    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F9F9),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            blurRadius: 6,
            spreadRadius: 1,
            color: Colors.grey.shade200,
            offset: const Offset(0, 3),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style:
                  const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(
            "Disponible à partir de $required points",
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
          const SizedBox(height: 14),

          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: available ? onTap : null,
              style: ElevatedButton.styleFrom(
                backgroundColor: available ? color : Colors.grey.shade400,
                padding:
                    const EdgeInsets.symmetric(horizontal: 26, vertical: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(22),
                ),
              ),
              child: const Text(
                "Profiter",
                style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ▬▬▬▬▬▬▬▬▬▬ UTILISATION D’UNE OFFRE ▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬▬
  void _useOffer(
      BuildContext context, PointsService service, int points, String name) {
    service.usePoints(points);

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("$points points utilisés pour : $name"),
        backgroundColor: Colors.redAccent,
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
