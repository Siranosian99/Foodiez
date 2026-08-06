import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:foodiez/models/catagory_model.dart';
import 'package:foodiez/models/food_model.dart';
import 'package:foodiez/models/request_model.dart';
import 'package:foodiez/firebase/admin_crud/admin_crud.dart';
import 'package:foodiez/firebase/category_crud/category_crud.dart';
import 'package:foodiez/firebase/firebase_services.dart';
import 'package:foodiez/firebase/fooditems_crud/fooditems_crud.dart';
import 'package:foodiez/firebase/login_signup_crud/login_signup_crud.dart';
import 'package:foodiez/firebase/orders_crud/orders_crud.dart';
import 'package:foodiez/firebase/users_crud/user_crud.dart';
import 'package:foodiez/user/viewmodels/getToken.dart';
import 'package:googleapis/dfareporting/v4.dart';

import '../core/notification_manager/notification_service.dart';
import '../models/user_model.dart';

class FirebaseCall {
  bool checker = false;
  List<UserModel> users = [];


  List<CategoryModel> catagories = [];

  final AdminCrud _adminCrud = AdminCrud();





  // void verifyOTP(String phoneNumber,String verificationId, String smsCode){
  //   services.verifyOTP(phoneNumber,verificationId, smsCode);
  // }


  //
  // void signInWithPhone(String phoneNumber) {
  //   _loginSignUpCrud.signInWithPhone(phoneNumber);
  // }





  // Future<List<UserModel>> fethUsers()async{
  //   users= await services.fetchUsers();
  //   return users;}











}
