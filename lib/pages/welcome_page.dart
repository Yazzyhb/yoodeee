import 'package:flutter/material.dart';
import '../utils/constants.dart';
import 'login_page.dart';

class WelcomePage extends StatelessWidget {//no changing data(doesnt need to be updated)
  const WelcomePage({super.key});

  @override
  

  Widget build(BuildContext context) {
      
    return Scaffold( // Orange background
    //Provides basic app structure (background, appBar, body, etc.)
      backgroundColor: AppColors.primary,
      body: SafeArea(//Adds padding //prevents content from going under
        child: Center(//Centers everything
          child: Padding(//24px all sides
            padding: const EdgeInsets.all(24.0),//Adds 24 pixels of space on all 4 sides.
            child: Column(
   
   
              mainAxisAlignment: MainAxisAlignment.center,//elements alignments
              children: [
                const Text(
                  'Bienvenue',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
                const Spacer(),//Flexible space
                const Icon(
                  Icons.restaurant_menu,
                  size: 100,
                  color: AppColors.white,
                ),
                const SizedBox(height: 40),//creates 40 pixels of vertical space instead of Padding for just spacing.
                const Text(
                  'Découvre les meilleurs plats autour de toi.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: AppColors.white,
                  ),
                ),
                const Spacer(),
                ElevatedButton(
                  onPressed: () {
                    Navigator.push(//Adds new screen on top of current screen
                      context,
                      MaterialPageRoute(//animation od the transition
                        builder: (context) => const LoginPage(),//creates a new screen
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.white,
                    foregroundColor: AppColors.primary,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 48,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Commencer',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
