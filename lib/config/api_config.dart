import 'dart:io';

class ApiConfig {
  // URL de base de l'API backend
  // Pour Android emulator: 'http://10.0.2.2:5000'
  // Pour iOS simulator: 'http://localhost:5000'
  // Pour device physique: 'http://VOTRE_IP_LOCALE:5000'
  
  static String get baseUrl {
    if (const bool.fromEnvironment('dart.vm.product')) {
      // Production
      return 'https://your-production-api.com';
    } else {
      // Développement
      if (Platform.isAndroid) {
        return 'http://10.0.2.2:5000';
      } else if (Platform.isIOS) {
        return 'http://localhost:5000';
      } else {
        return 'http://localhost:5000';
      }
    }
  }
}

