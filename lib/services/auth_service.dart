import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:io';
import 'package:url_launcher/url_launcher.dart';
import 'package:flutter/foundation.dart';

class AuthService {
  final SupabaseClient _supabase = Supabase.instance.client;

  Future<void> signInWithGoogle() async {
    try {
      if (kIsWeb) {
        // Pour le web
        await _supabase.auth.signInWithOAuth(
          OAuthProvider.google,
          redirectTo: 'http://localhost:3000/auth/callback',
        );
      } else {
        // Pour mobile
        final redirectUrl = _getRedirectUrl();
        
        // Lancer l'OAuth - Supabase gère automatiquement le callback via deep link
        await _supabase.auth.signInWithOAuth(
          OAuthProvider.google,
          redirectTo: redirectUrl,
          authScreenLaunchMode: LaunchMode.externalApplication,
        );
        
        // Note: Supabase Flutter gère automatiquement le callback via le deep link
        // L'utilisateur sera redirigé automatiquement vers l'app après authentification
        // Le provider écoute les changements d'état d'authentification
      }
    } catch (e) {
      final errorMessage = e.toString();
      if (errorMessage.contains('redirect_uri_mismatch')) {
        throw Exception('Erreur de configuration OAuth. Vérifiez les redirect URLs dans Supabase et Google Cloud Console.');
      }
      throw Exception('Erreur lors de la connexion: $errorMessage');
    }
  }

  Future<void> signInWithEmail(String email, String password) async {
    try {
      final response = await _supabase.auth.signInWithPassword(
        email: email.trim(),
        password: password,
      );
      
      if (response.user == null) {
        throw Exception('Erreur lors de la connexion');
      }
    } catch (e) {
      if (e.toString().contains('Invalid login credentials')) {
        throw Exception('Email ou mot de passe incorrect');
      }
      throw Exception('Erreur lors de la connexion: ${e.toString()}');
    }
  }

  String _getRedirectUrl() {
    // Pour mobile, on utilise un schéma d'URL personnalisé
    if (Platform.isAndroid) {
      return 'com.wallfit.mobile://login-callback';
    } else if (Platform.isIOS) {
      return 'com.wallfit.mobile://login-callback';
    }
    return 'http://localhost:3000/auth/callback';
  }

  Future<void> signOut() async {
    try {
      await _supabase.auth.signOut();
    } catch (e) {
      throw Exception('Erreur lors de la déconnexion: ${e.toString()}');
    }
  }

  Session? getCurrentSession() {
    return _supabase.auth.currentSession;
  }

  User? getCurrentUser() {
    return _supabase.auth.currentUser;
  }
}
