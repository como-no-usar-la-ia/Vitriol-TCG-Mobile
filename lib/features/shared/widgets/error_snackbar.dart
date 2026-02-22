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

String _errorMessage(Object error) {
  if (error is ApiError) return _translateApiError(error);
  return error.toString();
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
  final lower = message.toLowerCase();
  if (lower.contains('password') && lower.contains('uppercase')) {
    return 'La contraseña debe tener al menos una mayúscula';
  }
  if (lower.contains('password') && lower.contains('__REDACTADO_PASSWORDS__')) {
    return 'La contraseña debe tener al menos una minúscula';
  }
  if (lower.contains('password') && lower.contains('digit')) {
    return 'La contraseña debe tener al menos un número';
  }
  if (lower.contains('password') && (lower.contains('8') || lower.contains('length'))) {
    return 'La contraseña debe tener al menos 8 caracteres';
  }
  if (lower.contains('email') && lower.contains('valid')) {
    return 'Email inválido';
  }
  return message;
}
