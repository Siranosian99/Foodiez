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
import '../../user/widgets/items_card.dart';
import '../../user/widgets/loading_shimmer.dart';
part '../widgets/show_edit_food.dart';
part '../widgets/add_food_dialog.dart';
class FetchedInsideCategories extends StatefulWidget {
   String categoryName;
   FetchedInsideCategories({super.key,required this.categoryName});

  @override
  State<FetchedInsideCategories> createState() =>
      _FetchedInsideCategoriesState();
}

class _FetchedInsideCategoriesState extends State<FetchedInsideCategories>
    with LoadingShimmer, NavigatorMixin {



  @override
  void didChangeDependencies() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FoodItemProvider>().fetchAllFoods(widget.categoryName);
    });
    super.didChangeDependencies();
  }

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
            title: Text(widget.categoryName),
            actions: [
              IconButton(
                onPressed: () async {
                  _showAddFoodDialog(widget.categoryName,context);
                },

                icon: const FaIcon(
                  FontAwesomeIcons.plusCircle,
                  color: Colors.amber,
                ),
              ),
            ],
          ),
          body: foodItemProvider.isLoading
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
                key: ValueKey(foodItemProvider.foods[index].menuId),
                iconData: FaIcon(FontAwesomeIcons.solidEdit),
                onPress: () {
                  _showEditFoodDialog(index, foodItemProvider.foods[index].foodId,
                      context, foodItemProvider.foods[index], (
                          updatedFood) {
                          foodItemProvider.foods[index] = updatedFood['name'];
                          foodItemProvider.foods[index] = updatedFood['image'];
                          foodItemProvider.foods[index] = updatedFood['description'];
                          foodItemProvider.foods[index] = updatedFood['price'];
                          foodItemProvider.foods[index] = updatedFood['discount'];
                      });
                },
                foodItem:foodItemProvider.foods[index],
                index: index,
                keys:foodItemProvider.foods[index].keys,
              );
            },
          ),
        );
      },
    );
  }
}
