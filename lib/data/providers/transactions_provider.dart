import 'package:platinum/data/services/clients/banking_client.dart';
import 'package:platinum/src/transactions/transactions_page.dart';
import '../services/clients/_clients.dart';

final transactionsProvider = AutoDisposeAsyncNotifierProvider<Transactions, AsyncX<List<Transaction>>>(
  Transactions.new,
);

class Transactions extends AutoDisposeAsyncNotifier<AsyncX<List<Transaction>>>
    with AsyncXNotifierMixin<List<Transaction>> {
  @override
  Future<AsyncX<List<Transaction>>> build() => idle();

  @useResult
  RunXCallback<List<Transaction>> loadTransactions({String? accountId, String? type, int? limit}) =>
      handle(() async {
        final response = await ref.read(bankingClientProvider).getTransactions(accountId, type, limit);
        return response.data;
      });

  @useResult
  RunXCallback<List<Transaction>> refreshTransactions({String? accountId, String? type, int? limit}) =>
      handle(() async {
        final response = await ref.read(bankingClientProvider).getTransactions(accountId, type, limit);
        return response.data;
      });
}
