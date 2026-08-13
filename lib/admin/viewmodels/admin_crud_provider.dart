import 'package:flutter/cupertino.dart';
import 'package:foodiez/admin/repository/admin_crud_repository.dart';

class AdminCrudProvider extends ChangeNotifier{
  final AdminCrudRepository repository;
  AdminCrudProvider(this.repository);
  void createAdminAccount(String email, String password) {
    repository.createAdminAccount(email, password);
  }

  Future<void> loginAdminAccount(String email, String password, BuildContext ctx)async {
   await repository.loginAdminAccount(email, password, ctx);
  }
}