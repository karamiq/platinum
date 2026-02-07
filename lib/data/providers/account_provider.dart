import 'package:platinum/common_lib.dart';
import 'package:platinum/data/models/account_model.dart';

final postsProvider = FutureProvider<List<Account>>((ref) async {
  // final api = ref.read(bankingClientProvider);
  // return await api.getAccounts().data;
  final accounts = [
    Account(
      name: 'Gega Smith',
      title: 'OverBridge Expert',
      cardNumber: '4756 •••• •••• 9018',
      balance: 3469.52,
      accountType: AccountType.checking,
    ),
    Account(
      name: 'Gega Smith',
      title: 'Business Account',
      cardNumber: '5234 •••• •••• 7821',
      balance: 12845.30,
      accountType: AccountType.business,
    ),
  ];
  return accounts;
});
