/// Validadores de formularios compartidos.
class PasswordValidator {
  static bool hasMinLength(String password) => password.length >= 8;
  static bool hasUppercase(String password) =>
      password.contains(RegExp(r'[A-Z]'));
  static bool hasLowercase(String password) =>
      password.contains(RegExp(r'[a-z]'));
  static bool hasDigit(String password) => password.contains(RegExp(r'\d'));
  static bool isValid(String password) =>
      hasMinLength(password) &&
      hasUppercase(password) &&
      hasLowercase(password) &&
      hasDigit(password);
}

class EmailValidator {
  static final _regex = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
  static bool isValid(String email) => _regex.hasMatch(email);
}
