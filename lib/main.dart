import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'pages/welcome_page.dart';
import 'providers/user_preferences_provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => UserPreferencesProvider(),
      child: MaterialApp(
        title: 'Yoodee',
        debugShowCheckedModeBanner: false,
        home: const WelcomePage(),
      ),
    );
  }
}
/*import 'package:flutter/material.dart';
import 'pages/discover_page.dart'; // Assure-toi que le chemin est correct

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Yoodee',
      debugShowCheckedModeBanner: false,
      home: const DiscoverPage(), // On affiche directement DiscoverPage
    );
  }
}*/

