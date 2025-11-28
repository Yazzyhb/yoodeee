import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'pages/welcome_page.dart';
import 'providers/user_preferences_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://bcybihkpksrbymamdcyw.supabase.co',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJjeWJpaGtwa3NyYnltYW1kY3l3Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjI1MDc1ODEsImV4cCI6MjA3ODA4MzU4MX0.Dm51j2aTBl0Rcbi3O3IEwH2H14fSC5TRdSFajnjnlfM',
  );
  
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

