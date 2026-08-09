import 'package:foodiez/models/catagory_model.dart';

import '../../firebase/category_crud/category_crud.dart';


class CategoryRepository {

  final CategoriesCrud categoriesCrud;

  CategoryRepository(this.categoriesCrud);

 Future<List<CategoryModel>> fetchCategories()async{
   return await categoriesCrud.fetchAllCategories();

 }
  Future<void> addCategory(String name, String image,String menuId) async {
    await categoriesCrud.addCategory(name, image, menuId);
  }

  Future<void> updateCategory(
      int index, String name, String imageUrl, String key) async {
    await categoriesCrud.updateCategory(index, name, imageUrl, key);
  }

  Future<void> deleteCategory(int index) async {
    await categoriesCrud.deleteCategory(index);
  }


}
