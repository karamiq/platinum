import 'package:flutter/material.dart';
import 'package:form_validator/form_validator.dart';

class AppValidationBuilder extends ValidationBuilder {
  final BuildContext context;

  AppValidationBuilder({required this.context, required super.optional, super.locale});

  @override
  AppValidationBuilder add(StringValidationCallback validator) {
    validations.add(validator);
    return this;
  }

  @override
  AppValidationBuilder regExp(RegExp regExp, String message) =>
      add((v) => regExp.hasMatch(v!) ? null : message);

  AppValidationBuilder value(String? message) => add((v) => message);

  AppValidationBuilder facebookProfile() => regExp(
    RegExp(
      r"(?:(?:http|https)://)?(?:www.)?facebook.com/(?:(?:w)*#!/)?(?:pages/)?(?:[?w-]*/)?(?:profile.php?id=(?=d.*))?([w-]*)?",
    ),
    'Invalid Facebook profile URL',
  );

  AppValidationBuilder twitterProfile() =>
      regExp(RegExp(r"^https:\/\/[a-z]{2,3}\.twitter\.com\/.*$"), 'Invalid Twitter profile URL');
  AppValidationBuilder linkedinProfile() =>
      regExp(RegExp(r"^https:\/\/[a-z]{2,3}\.linkedin\.com\/.*$"), 'Invalid LinkedIn profile URL');

  AppValidationBuilder behanceProfile() =>
      regExp(RegExp(r"^https:\/\/[a-z]{2,3}\.behance\.net\/.*$"), 'Invalid Behance profile URL');

  AppValidationBuilder usernameAlter() => regExp(RegExp(r"^[a-zA-Z0-9_]{3,16}$"), 'Invalid username');
}
