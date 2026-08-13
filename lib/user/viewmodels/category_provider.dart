import 'package:flutter/cupertino.dart';

import '../../models/catagory_model.dart';
import '../repository/category_repository.dart';

class CategoryProvider  extends ChangeNotifier{
   final CategoryRepository repository;
  CategoryProvider(this.repository){
    fetchAllCategories();
  }
  List<CategoryModel> categories = [];

  Future<void> fetchAllCategories()async{
    categories=await repository.fetchCategories();
    notifyListeners();
  }

   // Future<List<CategoryModel>> fetchCategories()async{
   //   return await categoriesCrud.fetchAllCategories();
   //
   // }
   Future<void> addCategory(String name, String image,String menuId) async {
     await repository.addCategory(name, image,menuId);
     fetchAllCategories();
   }

   Future<void> updateCategory(
       int index, String name, String imageUrl, String key) async {
     await repository.updateCategory(index, name, imageUrl, key);
     fetchAllCategories();
   }

   Future<void> deleteCategory(int index) async {
     await repository.deleteCategory(index);
   fetchAllCategories();
   }


}