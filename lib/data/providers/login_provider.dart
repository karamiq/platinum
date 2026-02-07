import 'package:platinum/data/models/authentication_model.dart';
import 'package:platinum/data/providers/authentication_provider.dart';
import 'package:platinum/data/services/clients/auth_client.dart';

import '../services/clients/_clients.dart';

final loginProvider =
    AutoDisposeAsyncNotifierProvider<Login, AsyncX<AuthenticationModel>>(
  Login.new,
);

class Login extends AutoDisposeAsyncNotifier<AsyncX<AuthenticationModel>>
    with AsyncXNotifierMixin<AuthenticationModel> {
  @override
  Future<AsyncX<AuthenticationModel>> build() => idle();

  @useResult
  RunXCallback<AuthenticationModel> run(dynamic data) => handle(() async {
    final response = await ref.read(authClientProvider).login(data);
    final result = response.data;
    await ref.read(authenticationProvider.notifier).update((state) => result);
    return result;
  });
}
