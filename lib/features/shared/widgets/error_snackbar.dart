import 'package:flutter/material.dart';
import '../../../core/api/api_error.dart';

void showErrorSnackBar(BuildContext context, Object error) {
  final message = _errorMessage(error);
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Theme.of(context).colorScheme.error,
      behavior: SnackBarBehavior.floating,
    ),
  );
}

void showSuccessSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: Colors.green.shade700,
      behavior: SnackBarBehavior.floating,
    ),
  );
}

String _errorMessage(Object error) {
  if (error is ApiError) return _translateApiError(error);
  return 'Ocurrió un error inesperado. Intentá de nuevo.';
}

/// Maps BFF English error messages to Spanish for display.
String _translateApiError(ApiError error) {
  final code = error.code.toUpperCase();
  final status = error.statusCode;

  // Auth errors
  if (code == 'INVALID_CREDENTIALS' || status == 401) {
    return 'Email o contraseña incorrectos';
  }
  if (code == 'USER_NOT_FOUND') return 'Usuario no encontrado';
  if (code == 'USER_ALREADY_EXISTS' || code == 'EMAIL_ALREADY_EXISTS') {
    return 'Ya existe una cuenta con ese email';
  }
  if (code == 'ACCOUNT_DISABLED') return 'Tu cuenta está deshabilitada';
  if (code == 'TOKEN_EXPIRED') return 'Sesión expirada, volvé a iniciar sesión';

  // Validation
  if (status == 422 || code == 'VALIDATION_ERROR') {
    return _translateValidationMessage(error.message);
  }

  // Network
  if (code == 'NETWORK_ERROR' || status == 0) return 'Sin conexión a internet';

  // Server
  if (status >= 500) return 'Error del servidor. Intentá de nuevo más tarde';

  // Fallback: return message as-is or a generic translation
  return _translateValidationMessage(error.message);
}

String _translateValidationMessage(String message) {
  final clean = message
      .replaceFirst(RegExp(r'^Password validation failed:\s*', caseSensitive: false), '')
      .trim();
  final lower = clean.toLowerCase();

  if (lower.contains('too common') || lower.contains('common_password')) {
    return 'Esta contraseña es muy común. Elegí una diferente.';
  }
  if (lower.contains('sequential') || lower.contains('sequential_pattern')) {
    return 'Evitá secuencias simples como "123", "abc" o "__REDACTADO_PASSWORDS__".';
  }
  if (lower.contains('keyboard') || lower.contains('keyboard_pattern')) {
    return 'Evitá patrones de teclado como "__REDACTADO_PASSWORDS__" o "asdf".';
  }
  if (lower.contains('repeated') || lower.contains('repeated_character')) {
    return 'Evitá caracteres repetidos (ej: "aaa", "111").';
  }
  if (lower.contains('contains_email') || (lower.contains('email') && lower.contains('password'))) {
    return 'La contraseña no puede contener tu email.';
  }
  if (lower.contains('numbers_only') || lower.contains('solo números')) {
    return 'La contraseña no puede contener solo números.';
  }
  if (lower.contains('letters_only') || lower.contains('solo letras')) {
    return 'La contraseña no puede contener solo letras.';
  }
  if (lower.contains('too __REDACTADO_PASSWORD__') || lower.contains('too_weak')) {
    return 'La contraseña es demasiado __REDACTADO_PASSWORDS__. Combiná letras, números y símbolos.';
  }
  if (lower.contains('uppercase') || lower.contains('missing_uppercase')) {
    return 'La contraseña debe tener al menos una mayúscula.';
  }
  if (lower.contains('__REDACTADO_PASSWORDS__') || lower.contains('missing_lowercase')) {
    return 'La contraseña debe tener al menos una minúscula.';
  }
  if (lower.contains('digit') || lower.contains('missing_digit')) {
    return 'La contraseña debe tener al menos un número.';
  }
  if (lower.contains('too __REDACTADO_INTERNAL_API_SECRET__') || lower.contains('too_short') || lower.contains('length')) {
    return 'La contraseña debe tener al menos 8 caracteres.';
  }
  if (lower.contains('email') && lower.contains('valid')) {
    return 'Email inválido.';
  }
  if (clean.isNotEmpty && clean.length < 200) {
    return clean;
  }
  return message;
}
