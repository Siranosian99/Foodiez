import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/models/catagory_model.dart';
import 'package:foodiez/models/food_model.dart';
import 'package:foodiez/models/request_model.dart';
import 'package:foodiez/firebase/firebase_services.dart';
import 'package:foodiez/user/viewmodels/category_provider.dart';
import 'package:foodiez/user/viewmodels/food_item_provider.dart';
import 'package:foodiez/user/viewmodels/local_data_saver.dart';
import 'package:foodiez/user/viewmodels/navigator_method.dart';
import 'package:foodiez/user/viewmodels/provider.dart';
import 'package:provider/provider.dart';

import '../../core/constants/route_names.dart';
import '../widgets/items_card.dart';
import '../widgets/loading_shimmer.dart';

class InsideCatagories extends StatefulWidget {
  String categoryKey;

  InsideCatagories({required this.categoryKey});

  @override
  State<InsideCatagories> createState() => _InsideCatagoriesState();
}

class _InsideCatagoriesState extends State<InsideCatagories>
    with LoadingShimmer, NavigatorMixin {
  @override
  void didChangeDependencies() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<FoodItemProvider>().fetchAllFoods(widget.categoryKey);
    });
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return Consumer3<FoodProvider, CategoryProvider, FoodItemProvider>(builder:
        (context, foodProvider, categoryProvider, foodItemProvider, child) {
      return Scaffold(
          appBar: AppBar(
            iconTheme: IconThemeData(color: Colors.amber),
            backgroundColor: Colors.white,
            title: Text(widget.categoryKey),
            actions: [
              IconButton(
                onPressed: () async {
                  await LocalStorageService.getList(); // Ensure data is loaded
                  navigateTo(
                    RouteNames.bascket,
                    arguments:await LocalStorageService.getList(),
                  );
                },
                icon: const FaIcon(
                  FontAwesomeIcons.shoppingBasket,
                  color: Colors.amber,
                ),
              ),
            ],
          ),
          body: foodItemProvider.isLoading
              ? Center(child: buildShimmer())
              : foodItemProvider.foods.isEmpty
                  ? Center(
                      child: Image.asset(
                      'assets/images/oops.png',
                      scale: 4,
                    ))
                  : GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        crossAxisSpacing: 8.0,
                        mainAxisSpacing: 8.0,
                      ),
                      padding: const EdgeInsets.all(8.0),
                      itemCount: foodItemProvider.foods.length,
                      // Corrected to use foods.length
                      itemBuilder: (context, index) {
                        return ItemsCard(
                            iconData: FaIcon(FontAwesomeIcons.solidPlusSquare),
                            onPress: () async {
                              await foodProvider
                                  .addFoodItem(foodItemProvider.foods[index]);
                            },
                            foodItem: foodItemProvider.foods[index],
                            index: index,
                            keys: widget.categoryKey);
                      },
                    ));
    });
  }
}
