import 'package:flutter/material.dart';
import 'package:foodiez/widgets/list_tile_catagories.dart';
import '../../constants/route_names.dart';
import '../../data/models/catagory_model.dart';
import '../../data/models/food_model.dart';
import '../../firebase/firebase_service_call.dart';
part '../method/show_edit_category.dart';

class ItemsList extends StatefulWidget {
  const ItemsList({super.key});

  @override
  State<ItemsList> createState() => _ItemsListState();
}

class _ItemsListState extends State<ItemsList> {
  List<CategoryModel> categories = [];
  FirebaseCall call = FirebaseCall();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    fetchCategories();
  }

  void fetchCategories() async {
    categories = await call.fetchAllCategories();
    setState(() {
      categories;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
        itemBuilder: (context, index) => GestureDetector(
            onTap: (){
              Navigator.pushNamed(context, RouteNames.adminInsideCategory,
                  arguments:index );
            },
            child: ListTileCategories(
                onTap:()=>_showEditCategoryDialog(index,context,categories[index]),
                src: categories[index].image.toString(),
                ctgry: categories[index].name.toString(),
                keys: categories[index].keys.toString())),
        itemCount: categories.length);
  }
}
