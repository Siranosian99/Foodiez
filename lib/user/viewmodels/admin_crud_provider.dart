import 'package:flutter/cupertino.dart';
import 'package:foodiez/user/repository/admin_crud_repository.dart';

class AdminCrudProvider extends ChangeNotifier{
  final AdminCrudRepository repository;
  AdminCrudProvider(this.repository);
  void createAdminAccount(String email, String password) {
    adminCrud.registerUserAdmin(email, password);
  }

  void loginAdminAccount(String email, String password, BuildContext ctx) {
    adminCrud.signInUserAdmin(email, password, ctx);
  }
}