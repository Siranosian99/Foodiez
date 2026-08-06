import 'package:flutter/material.dart';
import 'package:foodiez/firebase/admin_crud/admin_crud.dart';

class AdminCrudRepository {
  final AdminCrud adminCrud;
  AdminCrudRepository(this.adminCrud);
  Future<void> createAdminAccount(String email, String password)async {
   await adminCrud.registerUserAdmin(email, password);
  }

  Future<void> loginAdminAccount(String email, String password, BuildContext ctx) async{
    await adminCrud.signInUserAdmin(email, password, ctx);
  }

}