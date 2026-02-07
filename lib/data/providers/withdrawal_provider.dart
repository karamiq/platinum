import 'package:platinum/data/services/clients/banking_client.dart';
import '../services/clients/_clients.dart';

final withdrawalProvider = AutoDisposeAsyncNotifierProvider<Withdrawal, AsyncX<Map<String, dynamic>>>(
  Withdrawal.new,
);

class Withdrawal extends AutoDisposeAsyncNotifier<AsyncX<Map<String, dynamic>>>
    with AsyncXNotifierMixin<Map<String, dynamic>> {
  @override
  Future<AsyncX<Map<String, dynamic>>> build() => idle();

  @useResult
  RunXCallback<Map<String, dynamic>> executeWithdrawal(Map<String, dynamic> data) => handle(() async {
    final response = await ref.read(bankingClientProvider).withdrawMoney(data);
    return response.data;
  });
}
