import '../../firebase/firebase_services.dart';

class ServiceRepository {
  final FirebaseServices services;
  ServiceRepository(this.services);
  Future<void> toggleIsReady(String id) async {
    await services.updateOrderIsReady(id);
  }
  Future<String?> getUsername() async {
    await services.getUserName();
    return null;
  }

}