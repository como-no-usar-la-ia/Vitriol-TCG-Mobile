import 'package:flutter/foundation.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Preferencias simples de la app (no sensitivas, pero reutiliza el storage
/// ya inicializado para no agregar dependencias nuevas).
class AppPrefs {
  static const _storage = FlutterSecureStorage(
    aOptions: AndroidOptions(encryptedSharedPreferences: true),
  );

  static const _keyOnboarding = 'mtcg_onboarding_done';

  Future<bool> isOnboardingDone() async {
    try {
      return await _storage.read(key: _keyOnboarding) == 'true';
    } catch (e) {
      debugPrint('[AppPrefs] Error leyendo onboarding flag: $e');
      return false;
    }
  }

  Future<void> setOnboardingDone() async {
    try {
      await _storage.write(key: _keyOnboarding, value: 'true');
    } catch (e) {
      debugPrint('[AppPrefs] Error guardando onboarding flag: $e');
    }
  }
}
