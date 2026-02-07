import 'package:platinum/data/models/user_model.dart';
import 'package:platinum/data/services/clients/banking_client.dart';
import '../services/clients/_clients.dart';

final userProfileProvider = AutoDisposeAsyncNotifierProvider<UserProfile, AsyncX<User>>(UserProfile.new);

class UserProfile extends AutoDisposeAsyncNotifier<AsyncX<User>> with AsyncXNotifierMixin<User> {
  @override
  Future<AsyncX<User>> build() => idle();

  @useResult
  RunXCallback<User> loadProfile() => handle(() async {
    final response = await ref.read(bankingClientProvider).getUserProfile();
    return response.data;
  });

  @useResult
  RunXCallback<User> updateProfile(Map<String, dynamic> data) => handle(() async {
    final response = await ref.read(bankingClientProvider).updateUserProfile(data);
    return response.data;
  });
}
