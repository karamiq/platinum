import 'package:platinum/data/models/authentication_model.dart';
import 'package:platinum/data/shared_preference/preferences.dart';
import 'package:platinum/router/app_router.dart';
import 'package:flutter/material.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'object_preference_provider.dart';

final authenticationProvider =
    AutoDisposeNotifierProvider<Authentication, AuthenticationModel?>(
  Authentication.new,
);

class Authentication extends AutoDisposeNotifier<AuthenticationModel?>
    with NullableObjectPreferenceProvider<AuthenticationModel> {
  @override
  @protected
  String get key => Preferences.authentication;

  @override
  AuthenticationModel? build() => firstBuild();

  @override
  AuthenticationModel? fromJson(Map<String, dynamic>? map) =>
      map == null ? null : AuthenticationModel.fromJson(map);

  @override
  Map<String, dynamic>? toJson(AuthenticationModel? value) => value?.toJson();

  Future<void> logout() async {
    await clear();
    // ignore: avoid_manual_providers_as_generated_provider_dependency
    ref.read(routerProvider).go(RoutesDocument.login);
  }

  bool isSignedIn() => state?.token != null;
}
