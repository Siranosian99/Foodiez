import 'package:flutter/material.dart';
import 'package:foodiez/user/viewmodels/category_provider.dart';
import 'package:foodiez/user/widgets/list_tile_catagories.dart';
import 'package:provider/provider.dart';
import '../../core/constants/route_names.dart';
import '../../models/catagory_model.dart';
import '../../models/food_model.dart';
import '../../firebase/firebase_service_call.dart';
part '../viewmodels/show_edit_category.dart';

class ItemsList extends StatefulWidget {
  const ItemsList({super.key});

  @override
  State<ItemsList> createState() => _ItemsListState();
}

class _ItemsListState extends State<ItemsList> {


  @override
  Widget build(BuildContext context) {
    return Consumer<CategoryProvider>(builder: (context,provider,child){
      return ListView.builder(
          itemBuilder: (context, index) => GestureDetector(
              onTap: (){
                Navigator.pushNamed(context, RouteNames.adminInsideCategory,
                    arguments:index );
              },
              child: ListTileCategories(
                  onTap:()=>_showEditCategoryDialog(index,context,provider.categories[index]),
                  src: provider.categories[index].image.toString(),
                  ctgry: provider.categories[index].name.toString(),
                  keys: provider.categories[index].keys.toString())),
          itemCount: provider.categories.length);
    });
  }
}
