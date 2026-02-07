import 'package:platinum/data/models/authentication_model.dart';
import 'package:platinum/data/services/clients/callback.dart';

import '_clients.dart';

part "auth_client.g.dart";

@RestApi()
abstract class AuthClient {
  factory AuthClient(Dio dio, {String baseUrl}) = _AuthClient;

  @POST('/login')
  FutureApiResponse<AuthenticationModel> login(@Body() dynamic data);

  @POST('/register')
  FutureApiResponse<AuthenticationModel> register(@Body() dynamic data);
}

final authClientProvider = Provider<AuthClient>((ref) {
  return AuthClient(ref.read(dioProvider));
});
