import '../../firebase/firebase_services.dart';

class ServiceRepository {
  final FirebaseServices services;

  ServiceRepository(this.services);

  Future<void> toggleIsReady(String id) async {
    await services.updateOrderIsReady(id);
  }

  Future<String?> getUsername() async {
    return await services.getUserName();
  }

  Future<String?> getUserDocId(String orderId) async {
    return await services.getUserDocId(orderId);
  }
  Future<List<String>?> getUserTokens(String userId) async {
    return await services.getUserTokens(userId);
  }
}
