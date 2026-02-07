import 'package:platinum/data/services/clients/banking_client.dart';
import '../services/clients/_clients.dart';

final transferProvider = AutoDisposeAsyncNotifierProvider<Transfer, AsyncX<Map<String, dynamic>>>(
  Transfer.new,
);

class Transfer extends AutoDisposeAsyncNotifier<AsyncX<Map<String, dynamic>>>
    with AsyncXNotifierMixin<Map<String, dynamic>> {
  @override
  Future<AsyncX<Map<String, dynamic>>> build() => idle();

  @useResult
  RunXCallback<Map<String, dynamic>> executeTransfer(Map<String, dynamic> data) => handle(() async {
    final response = await ref.read(bankingClientProvider).transferMoney(data);
    return response.data;
  });
}
