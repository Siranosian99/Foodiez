import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/models/catagory_model.dart';
import 'package:foodiez/models/food_model.dart';
import 'package:foodiez/models/request_model.dart';
import 'package:foodiez/firebase/firebase_services.dart';
import 'package:foodiez/user/viewmodels/category_provider.dart';
import 'package:foodiez/user/viewmodels/food_item_provider.dart';
import 'package:foodiez/user/viewmodels/navigator_method.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';
import '../../user/viewmodels/shared_prefences.dart';
import '../../user/widgets/items_card.dart';
import '../../user/widgets/loading_shimmer.dart';
part '../viewmodels/show_edit_food.dart';
part '../viewmodels/add_food_dialog.dart';
class FetchedInsideCatagories extends StatefulWidget {
  @override
  State<FetchedInsideCatagories> createState() =>
      _FetchedInsideCatagoriesState();
}

class _FetchedInsideCatagoriesState extends State<FetchedInsideCatagories>
    with LoadingShimmer, NavigatorMixin {
  late final int? inx;
  String titleTxt = '';
  List<CategoryModel> categories = [];

  // List<FoodModel> foods = [];
  bool isLoading = true;

  // @override
  // void didChangeDependencies() {
  //   super.didChangeDependencies();
  //   fetchData();
  // }

  // Future<void> fetchData() async {
  //   inx = ModalRoute
  //       .of(context)
  //       ?.settings
  //       .arguments as int?;
  //   if (inx != null) {
  //     categories = await call.fetchAllCategories();
  //     titleTxt = categories[inx!].name;
  //     if (categories.isNotEmpty) {
  //       foods = await call.fetchAllFoods(categories[inx!].keys);
  //       titleTxt = categories[inx!].name;
  //     }
  //     setState(() {
  //       isLoading = false;
  //     });
  //   }
  // }


  @override
  Widget build(BuildContext context) {
    return Consumer2<CategoryProvider,FoodItemProvider>(
      builder: (context, categoryProvider,foodItemProvider, child) {
        return Scaffold(
          appBar: AppBar(
            iconTheme: IconThemeData(
                color: Colors.amber
            ),
            backgroundColor: Colors.white,
            title: Text(titleTxt),
            actions: [
              IconButton(
                onPressed: () async {
                  _showAddFoodDialog(categories[inx!].keys.toString(),context);
                },

                icon: const FaIcon(
                  FontAwesomeIcons.plusCircle,
                  color: Colors.amber,
                ),
              ),
            ],
          ),
          body: isLoading
              ? Center(child: buildShimmer()
          )
              : foodItemProvider.foods.isEmpty
              ? Center(child: Image.asset('assets/images/oops.png', scale: 4,))
              : GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 8.0,
              mainAxisSpacing: 8.0,
            ),
            padding: const EdgeInsets.all(8.0),
            itemCount: foodItemProvider.foods.length, // Corrected to use foods.length
            itemBuilder: (context, index) {
              return ItemsCard(
                iconData: FaIcon(FontAwesomeIcons.solidEdit),
                onPress: () {
                  _showEditFoodDialog(index,
                      context, foodItemProvider.foods[index], (
                          updatedFood) {
                        setState(() {
                          foodItemProvider.foods[index] = updatedFood['name'];
                          foodItemProvider.foods[index] = updatedFood['image'];
                          foodItemProvider.foods[index] = updatedFood['description'];
                          foodItemProvider.foods[index] = updatedFood['price'];
                          foodItemProvider.foods[index] = updatedFood['discount'];
                        });
                      });
                },
                foodItem:foodItemProvider.foods[index],
                index: index,
                keys: categoryProvider.categories[inx!].keys.toString(),
              );
            },
          ),
        ); ;
      },
    );
  }
}
