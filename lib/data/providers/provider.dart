import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

final sharedPreferencesProvider = Provider<SharedPreferences>(
  (ref) => throw UnimplementedError(
    'sharedPreferencesProvider must be overridden in ProviderScope (see main.dart).',
  ),
);

extension SharedPreferencesRefX on Ref {
  SharedPreferences get sharedPreferences => read(sharedPreferencesProvider);
}
