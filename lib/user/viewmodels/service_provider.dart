import 'package:flutter/cupertino.dart';
import 'package:foodiez/user/repository/service_repository.dart';

class ServiceProvider  extends ChangeNotifier{
  final ServiceRepository repository;
  ServiceProvider(this.repository);
  Future<void> toggleIsReady(String id) async {
    await repository.toggleIsReady(id);
  }
  Future<String?> getUsername() async {
    await repository.getUsername();
    return null;
  }
}