import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../core/prefs/app_prefs.dart';

final appPrefsProvider = Provider<AppPrefs>((ref) => AppPrefs());

/// Flag de onboarding completado.
/// Inicializado en main.dart con el valor real leído de storage antes del
/// primer frame. Actualizarlo vía .notifier cuando el usuario completa el
/// onboarding.
final onboardingDoneProvider = StateProvider<bool>((ref) => false);
