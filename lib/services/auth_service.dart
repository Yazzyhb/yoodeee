import 'package:supabase_flutter/supabase_flutter.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  // Password validation
  String? validatePassword(String password) {
    if (password.length < 8) return 'Minimum 8 caractères requis';
    if (!password.contains(RegExp(r'[A-Z]'))) return 'Au moins une majuscule requise';
    if (!password.contains(RegExp(r'[0-9]'))) return 'Au moins un chiffre requis';
    if (!password.contains(RegExp(r'[@#\$%^&*(),.?":{}|<>]'))) return 'Au moins un caractère spécial requis (@#\$%^&*...)';
    return null;
  }

  // Sign up
  Future<Map<String, dynamic>> signUp({
    required String email,
    required String password,
    required String fullName,
    required String university,
  }) async {
    try {
      final passwordError = validatePassword(password);
      if (passwordError != null) {
        return {'success': false, 'message': passwordError};
      }

      final response = await _supabase.auth.signUp(
        email: email,
        password: password,
        data: {'full_name': fullName, 'university': university},
      );

      if (response.user != null) {
        return {'success': true, 'message': 'Inscription réussie!'};
      }
      return {'success': false, 'message': 'Erreur lors de l\'inscription'};
    } catch (e) {
      return {'success': false, 'message': e.toString()};
    }
  }

  // Sign in
  Future<Map<String, dynamic>> signIn({
    required String email,
    required String password,
  }) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email,
        password: password,
      );

      if (response.user != null) {
        return {'success': true, 'message': 'Connexion réussie!'};
      }
      return {'success': false, 'message': 'Email ou mot de passe incorrect'};
    } catch (e) {
      return {'success': false, 'message': 'Email ou mot de passe incorrect'};
    }
  }



  // Send OTP code to email
  Future<Map<String, dynamic>> sendResetOTP(String email) async {
    try {
      await _supabase.auth.signInWithOtp(
        email: email,
        shouldCreateUser: false,
        emailRedirectTo: null,
      );
      return {'success': true, 'message': 'Code envoyé à votre email'};
    } catch (e) {
      return {'success': false, 'message': 'Erreur: ${e.toString()}'};
    }
  }

  // Verify OTP and update password
  Future<Map<String, dynamic>> verifyOtpAndResetPassword(String email, String otp, String newPassword) async {
    try {
      await _supabase.auth.verifyOTP(type: OtpType.email, email: email, token: otp);
      await _supabase.auth.updateUser(UserAttributes(password: newPassword));
      await _supabase.auth.signOut();
      return {'success': true, 'message': 'Mot de passe réinitialisé'};
    } catch (e) {
      return {'success': false, 'message': 'Code invalide'};
    }
  }

  // Sign out
  Future<void> signOut() async {
    await _supabase.auth.signOut();
  }

  // Get current user
  User? get currentUser => _supabase.auth.currentUser;
}
