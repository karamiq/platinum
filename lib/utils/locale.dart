import 'package:flutter/cupertino.dart';
import 'package:form_validator/form_validator.dart';

class AppFormValidatorLocale extends FormValidatorLocale {
  final BuildContext context;

  AppFormValidatorLocale(this.context);

  @override
  String name() => 'AppFormValidatorLocale';

  @override
  String minLength(String v, int n) => 'Minimum length is $n';

  @override
  String maxLength(String v, int n) => 'Maximum length is $n';

  @override
  String email(String v) => 'Invalid email';

  @override
  String phoneNumber(String v) => 'Invalid phone number';

  @override
  String required() => 'This field is required';

  @override
  String url(String v) => 'Invalid URL';

  @override
  String ip(String v) => throw UnimplementedError();

  @override
  String ipv6(String v) => throw UnimplementedError();
}
