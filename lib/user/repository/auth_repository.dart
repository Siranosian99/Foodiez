import 'package:flutter/cupertino.dart';
import 'package:foodiez/firebase/login_signup_crud/login_signup_crud.dart';
import 'package:foodiez/firebase/users_crud/user_crud.dart';
import 'package:foodiez/user/views/login_screen.dart';

import '../../models/user_model.dart';

class UserAuthRepository {
  final UserCrud userCrud;
  final LoginSignUpCrud loginSignUpCrud;
UserAuthRepository(this.userCrud,this.loginSignUpCrud);

  Future<bool> EmailVerified() async {
   return await loginSignUpCrud.isEmailVerified();
  }
  void checkSignIn() {
    loginSignUpCrud.checkSignIn();
  }

  Future<void> createAccount(
      String email, String password, String phone, String uName)async {
  await  userCrud.createAccount(email, password, phone, uName);
  }

  Future<void> loginAccount(String email, String password, BuildContext ctx) async{
   await loginSignUpCrud.loginAccount(email, password, ctx);
  }

  Future<void> signOut(BuildContext context) async{
   await loginSignUpCrud.signOut(context);
  }

  Future<List<UserModel>> fetchUsers() async => userCrud.fetchUsers();

  Future<void> updateUser(int index, String email, String password,
      String phone, String uName) async {
    await userCrud.updateUser(index, email, password, phone, uName);
  }

  Future<void> deleteUser(int index) async {
    await userCrud.deleteUser(index);
  }

  Future<void> resetCurrentUserPassword(
      BuildContext context, String email) async {
    await userCrud.resetPassword(context, email);
  }

  Future<String> fetchDataByUid() async {
    return await userCrud.fetchDataByUid();
  }

}
