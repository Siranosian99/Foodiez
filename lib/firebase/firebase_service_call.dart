import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:foodiez/data/models/catagory_model.dart';
import 'package:foodiez/data/models/food_model.dart';
import 'package:foodiez/data/models/request_model.dart';
import 'package:foodiez/firebase/admin_crud/admin_crud.dart';
import 'package:foodiez/firebase/category_crud/category_crud.dart';
import 'package:foodiez/firebase/firebase_services.dart';
import 'package:foodiez/firebase/fooditems_crud/fooditems_crud.dart';
import 'package:foodiez/firebase/login_signup_crud/login_signup_crud.dart';
import 'package:foodiez/firebase/orders_crud/orders_crud.dart';
import 'package:foodiez/firebase/users_crud/user_crud.dart';
import 'package:foodiez/methods/getToken.dart';
import 'package:googleapis/dfareporting/v4.dart';

import '../data/models/user_model.dart';
import '../notification_manager/notification_service.dart';

class FirebaseCall {
  bool checker = false;
  List<UserModel> users = [];
  List<FoodModel> foods = [];
  List<RequestModel> orders = [];
  List<CategoryModel> catagories = [];
  final FirebaseServices _services = FirebaseServices();
  final OrdersCrud _ordersCrud=OrdersCrud();
  final AdminCrud _adminCrud =AdminCrud();
  final UserCrud _userCrud =UserCrud();
  final LoginSignUpCrud _loginSignUpCrud= LoginSignUpCrud();
  final FoodItemsCrud _foodItemsCrud=FoodItemsCrud();
  final CategoriesCrud _categoriesCrud=CategoriesCrud();

  void checkSignIn() {
    _loginSignUpCrud.checkSignIn();
  }

  void createAccount(
      String email, String password, String phone, String uName) {
    _userCrud.createAccount(email, password, phone, uName);
  }

  void loginAccount(String email, String password, BuildContext ctx) {
    _loginSignUpCrud.loginAccount(email, password, ctx);
  }

  void signOut(BuildContext context) {
    _loginSignUpCrud.signOut(context);
  }

  // void verifyOTP(String phoneNumber,String verificationId, String smsCode){
  //   services.verifyOTP(phoneNumber,verificationId, smsCode);
  // }
  Future<bool> EmailVerified() async {
    _loginSignUpCrud.isEmailVerified();
    return checker;
  }
  //
  // void signInWithPhone(String phoneNumber) {
  //   _loginSignUpCrud.signInWithPhone(phoneNumber);
  // }

  Future<List<CategoryModel>> fetchAllCategories() async {
    catagories = await _categoriesCrud.fetchAllCategories();
    return catagories;
  }

  Future<List<RequestModel>> fetchOrders() async {
    orders = await _ordersCrud.fetchOrders();
    return orders;
  }

  Future<List<FoodModel>> fetchAllFoods(String key) async {
    foods = await _foodItemsCrud.fetchAllFoods(key);
    return foods;
  }

  // Future<List<UserModel>> fethUsers()async{
  //   users= await services.fetchUsers();
  //   return users;}
  Future<void> requestOrder(String comment, String totalPrice,
      List<FoodModel> orderedFoodList, String name, String address,bool isReady,int status) async {
    await _ordersCrud.requestOrder(
        comment, totalPrice, orderedFoodList, name, address,isReady,status);
    await NotificationService.sendNotification(
      GetToken.token,
      "Your New Order is Confirmed",
      "Hello $name, your order of $totalPrice֏ has been confirmed!",
    );
  }
  Future<void> toggleIsReady(String id) async{
    await _services.updateOrderIsReady(id);
  }
  Future<void> resetCurrentUserPassword(BuildContext context,String email) async {
    await _userCrud.resetPassword(context,email);
  }

  Future<void> updateFoodItem(int index, String name, String description,
      String imageUrl, String price, String discount, String key) async {
    await _foodItemsCrud.updateFoodItem(
        index, name, description, imageUrl, price, discount, key);
  }

  Future<void> deleteFoodItem(int index) async {
    await _foodItemsCrud.deleteFoodItem(index);
  }

  Future<void> addFoodItem(
      int count,
      String menuId,
      String name,
      String description,
      String image,
      String price,
      String discount,
      String key) async {
    await _foodItemsCrud.addFoodItem(
        count, menuId, name, description, image, price, discount, key);
  }

  Future<void> addCategory(String name, String image, String key) async {
    await _categoriesCrud.addCategory(name, image, key);
  }

  Future<void> updateCategory(
      int index, String name, String imageUrl, String key) async {
    await _categoriesCrud.updateCategory(index, name, imageUrl, key);
  }

  Future<void> deleteCategory(int index) async {
    await _categoriesCrud.deleteCategory(index);
  }

  void createAdminAccount(String email, String password) {
    _adminCrud.registerUserAdmin(email, password);
  }

  void loginAdminAccount(String email, String password, BuildContext ctx) {
    _adminCrud.signInUserAdmin(email, password, ctx);
  }

  Future<List<UserModel>> fetchUsers() async => _userCrud.fetchUsers();

  Future<void> updateUser(int index, String email, String password,
      String phone, String uName) async {
    await _userCrud.updateUser(index, email, password, phone, uName);
  }

  Future<void> deleteUser(int index) async {
    await _userCrud.deleteUser(index);
  }

  Future<String?> getUsername() async {
    await _services.getUserName();
  }
}
