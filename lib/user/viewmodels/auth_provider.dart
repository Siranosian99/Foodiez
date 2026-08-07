import 'package:flutter/cupertino.dart';
import 'package:foodiez/user/repository/auth_repository.dart';

import '../../models/user_model.dart';
import '../repository/auth_repository.dart';

class UserAuthProvider extends ChangeNotifier {
  final UserAuthRepository repository;
  List<UserModel> users = [];

  UserAuthProvider(this.repository);

  Future<bool> EmailVerified() async {
    return await repository.EmailVerified();
  }

  void checkSignIn() {
    repository.checkSignIn();
  }

  Future<void> createAccount(
      String email, String password, String phone, String uName) async {
    await repository.createAccount(email, password, phone, uName);
  }

  Future<void> loginAccount(
      String email, String password, BuildContext ctx) async {
    await repository.loginAccount(email, password, ctx);
  }

  Future<void> signOut(BuildContext context) async {
    await repository.signOut(context);
  }

  Future<List<UserModel>> fetchUsers() async {
    users = await repository.fetchUsers();
    notifyListeners();
    return users;
  }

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
