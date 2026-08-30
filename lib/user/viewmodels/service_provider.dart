import 'package:flutter/cupertino.dart';
import 'package:foodiez/user/repository/service_repository.dart';

class ServiceProvider extends ChangeNotifier {
  final ServiceRepository repository;

  ServiceProvider(this.repository);

  Future<void> toggleIsReady(String id) async {
    await repository.toggleIsReady(id);
  }

  Future<String?> getUsername() async {
    return await repository.getUsername();
  }

  Future<String?> getUserDocId(String orderId) async {
    return await repository.getUserDocId(orderId);
  }
  Future<List<String>?> getUserTokens(String userId) async {
    final data= await repository.getUserTokens(userId);
    print("----------------------------------$data");
    return data;
  }
}
