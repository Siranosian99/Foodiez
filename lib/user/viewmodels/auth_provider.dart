import 'package:flutter/cupertino.dart';
import 'package:foodiez/user/repository/auth_repository.dart';

import '../../models/user_model.dart';
import '../repository/auth_repository.dart';

class UserAuthProvider  extends ChangeNotifier{
  final UserAuthRepository repository;

  UserAuthProvider(this.repository);

  Future<bool> EmailVerified() async {
   return await repository.EmailVerified();

  }
  void checkSignIn() {
    repository.checkSignIn();
  }

  void createAccount(
      String email, String password, String phone, String uName) {
    repository.createAccount(email, password, phone, uName);
  }

  void loginAccount(String email, String password, BuildContext ctx) {
    repository.loginAccount(email, password, ctx);
  }

  void signOut(BuildContext context) {
    repository.signOut(context);
  }

  Future<List<UserModel>> fetchUsers() async => repository.fetchUsers();

  Future<void> updateUser(int index, String email, String password,
      String phone, String uName) async {
    await repository.updateUser(index, email, password, phone, uName);
  }

  Future<void> deleteUser(int index) async {
    await repository.deleteUser(index);
  }

  Future<void> resetCurrentUserPassword(
      BuildContext context, String email) async {
    await repository.resetCurrentUserPassword(context, email);
  }


}