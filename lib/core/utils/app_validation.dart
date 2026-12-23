import 'package:evently_john/core/extension/context_extension.dart';
import 'package:flutter/material.dart';

class AppValidation {
  AppValidation._();

  static final RegExp _emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
  static final RegExp _nameRegex = RegExp(r'^[\p{L}\s]+$', unicode: true);
  static final RegExp _uppercaseRegex = RegExp(r'[A-Z]');
  static final RegExp _lowercaseRegex = RegExp(r'[a-z]');
  static final RegExp _digitRegex = RegExp(r'[0-9]');
  static final RegExp _specialCharRegex = RegExp(r'[^a-zA-Z0-9\s]');

  static const int minNameLength = 3;
  static const int minPasswordLength = 8;

  static String? validateName(String? name, BuildContext context) {
    final trimmedName = name?.trim() ?? '';
    if (trimmedName.isEmpty) {
      return context.localizations.enterYourName;
    }
    if (trimmedName.length < minNameLength) {
      return context.localizations.invalidName;
    }
    if (!_nameRegex.hasMatch(trimmedName)) {
      return context.localizations.nameLettersOnly;
    }
    return null;
  }

  static String? validateEmail(String? email, BuildContext context) {
    final trimmedEmail = email?.trim() ?? '';
    if (trimmedEmail.isEmpty) {
      return context.localizations.enterYourEmail;
    }
    if (!_emailRegex.hasMatch(trimmedEmail)) {
      return context.localizations.invalidEmail;
    }
    return null;
  }

  static String? validateLoginPassword(String? password, BuildContext context) {
    if (password == null || password.isEmpty) {
      return context.localizations.enterYourPassword;
    }
    return null;
  }

  static String? validatePassword(String? password, BuildContext context) {
    if (password == null || password.isEmpty) {
      return context.localizations.enterYourPassword;
    }
    if (password.length < minPasswordLength) {
      return context.localizations.passwordTooShort;
    }
    if (!_uppercaseRegex.hasMatch(password)) {
      return context.localizations.passwordUppercaseRequired;
    }
    if (!_lowercaseRegex.hasMatch(password)) {
      return context.localizations.passwordLowercaseRequired;
    }
    if (!_digitRegex.hasMatch(password)) {
      return context.localizations.passwordNumberRequired;
    }
    if (!_specialCharRegex.hasMatch(password)) {
      return context.localizations.passwordSpecialCharRequired;
    }
    return null;
  }

  static String? validateConfirmPassword(
    String? confirmPassword,
    String password,
    BuildContext context,
  ) {
    if (confirmPassword == null || confirmPassword.isEmpty) {
      return context.localizations.confirmYourPassword;
    }
    if (confirmPassword != password) {
      return context.localizations.passwordsDoNotMatch;
    }
    return null;
  }
}