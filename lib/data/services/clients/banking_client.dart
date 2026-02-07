import 'package:platinum/data/models/account_model.dart';
import 'package:platinum/data/models/user_model.dart';
import 'package:platinum/src/transactions/transactions_page.dart';
import 'package:platinum/data/services/clients/callback.dart';
import '_clients.dart';

part "banking_client.g.dart";

@RestApi()
abstract class BankingClient {
  factory BankingClient(Dio dio, {String baseUrl}) = _BankingClient;

  @GET('/accounts')
  FutureApiResponse<List<Account>> getAccounts();

  @GET('/profile')
  FutureApiResponse<User> getUserProfile();

  @PUT('/profile')
  FutureApiResponse<User> updateUserProfile(@Body() Map<String, dynamic> data);

  @GET('/transactions')
  FutureApiResponse<List<Transaction>> getTransactions(
    @Query('accountId') String? accountId,
    @Query('type') String? type,
    @Query('limit') int? limit,
  );

  @POST('/transfer')
  FutureApiResponse<dynamic> transferMoney(@Body() Map<String, dynamic> data);

  @POST('/withdraw')
  FutureApiResponse<dynamic> withdrawMoney(@Body() Map<String, dynamic> data);
}

// Use mock client for development
final bankingClientProvider = Provider<BankingClient>((ref) {
  return BankingClient(ref.read(dioProvider));
});
