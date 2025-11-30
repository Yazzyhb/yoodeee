import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/welcome_page.dart';
import 'providers/user_preferences_provider.dart';
import 'services/points_service.dart'; // ✅ Ajoute juste cette ligne

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserPreferencesProvider(),
      child: ChangeNotifierProvider( // ✅ Ajoute juste ces 3 lignes
        create: (_) => PointsService(),
        child: MaterialApp(
          title: 'Yoodee',
          debugShowCheckedModeBanner: false,
          home: const WelcomePage(),
        ),
      ),
    );
  }
}
