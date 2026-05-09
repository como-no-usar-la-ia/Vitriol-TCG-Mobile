import 'package:flutter/material.dart';
import '../../../core/api/api_error.dart';
import '../../../core/extensions/context_extensions.dart';
import '../../../core/theme/vitriol_theme.dart';

void showErrorSnackBar(BuildContext context, Object error) {
  final message = _errorMessage(context, error);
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
      content: Text('✓ $message'),
      backgroundColor: VitrioleColors.vitriolDim,
      behavior: SnackBarBehavior.floating,
    ),
  );
}

String _errorMessage(BuildContext context, Object error) {
  if (error is ApiError) return _translateApiError(context, error);
  return context.l10n.errorUnexpected;
}

/// Maps BFF English error messages to Spanish for display.
String _translateApiError(BuildContext context, ApiError error) {
  final code = error.code.toUpperCase();
  final status = error.statusCode;

  // Auth errors
  if (code == 'INVALID_CREDENTIALS' || status == 401) {
    return context.l10n.errorInvalidCredentials;
  }
  if (code == 'USER_NOT_FOUND') return context.l10n.errorUserNotFound;
  if (code == 'USER_ALREADY_EXISTS' || code == 'EMAIL_ALREADY_EXISTS') {
    return context.l10n.errorEmailAlreadyExists;
  }
  if (code == 'ACCOUNT_DISABLED') return context.l10n.errorAccountDisabled;
  if (code == 'TOKEN_EXPIRED') return context.l10n.errorSessionExpired;

  // Validation
  if (status == 422 || code == 'VALIDATION_ERROR') {
    return _translateValidationMessage(context, error.message);
  }

  // Network
  if (code == 'NETWORK_ERROR' || status == 0) return context.l10n.errorNetworkOffline;

  // Server
  if (status >= 500) return context.l10n.errorServer;

  // Fallback: return message as-is or a generic translation
  return _translateValidationMessage(context, error.message);
}

String _translateValidationMessage(BuildContext context, String message) {
  final clean = message
      .replaceFirst(RegExp(r'^Password validation failed:\s*', caseSensitive: false), '')
      .trim();
  final lower = clean.toLowerCase();

  if (lower.contains('too common') || lower.contains('common_password')) {
    return context.l10n.errorPasswordTooCommon;
  }
  if (lower.contains('sequential') || lower.contains('sequential_pattern')) {
    return context.l10n.errorPasswordSequential;
  }
  if (lower.contains('keyboard') || lower.contains('keyboard_pattern')) {
    return context.l10n.errorPasswordKeyboardPattern;
  }
  if (lower.contains('repeated') || lower.contains('repeated_character')) {
    return context.l10n.errorPasswordRepeatedChars;
  }
  if (lower.contains('contains_email') || (lower.contains('email') && lower.contains('password'))) {
    return context.l10n.errorPasswordContainsEmail;
  }
  if (lower.contains('numbers_only') || lower.contains('solo números')) {
    return context.l10n.errorPasswordNumbersOnly;
  }
  if (lower.contains('letters_only') || lower.contains('solo letras')) {
    return context.l10n.errorPasswordLettersOnly;
  }
  if (lower.contains('too __REDACTADO_PASSWORD__') || lower.contains('too_weak')) {
    return context.l10n.errorPasswordTooWeak;
  }
  if (lower.contains('uppercase') || lower.contains('missing_uppercase')) {
    return context.l10n.errorPasswordMissingUppercase;
  }
  if (lower.contains('__REDACTADO_PASSWORDS__') || lower.contains('missing_lowercase')) {
    return context.l10n.errorPasswordMissingLowercase;
  }
  if (lower.contains('digit') || lower.contains('missing_digit')) {
    return context.l10n.errorPasswordMissingDigit;
  }
  if (lower.contains('too __REDACTADO_INTERNAL_API_SECRET__') || lower.contains('too_short') || lower.contains('length')) {
    return context.l10n.errorPasswordTooShort;
  }
  if (lower.contains('email') && lower.contains('valid')) {
    return context.l10n.errorInvalidEmail;
  }
  if (clean.isNotEmpty && clean.length < 200) {
    return clean;
  }
  return message;
}
