import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/data/models/catagory_model.dart';
import 'package:foodiez/data/models/food_model.dart';
import 'package:foodiez/data/models/request_model.dart';
import 'package:foodiez/firebase/firebase_services.dart';
import 'package:foodiez/methods/navigator_method.dart';
import 'package:shimmer/shimmer.dart';
import '../../constants/route_names.dart';
import '../../firebase/firebase_service_call.dart';
import '../../methods/shared_prefences.dart';
import '../../widgets/items_card.dart';
import '../../widgets/loading_shimmer.dart';
part '../method/show_edit_food.dart';
part '../method/add_food_dialog.dart';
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
  List<RequestModel> orders = [];
  List<FoodModel> foods = [];
  FirebaseCall call = FirebaseCall();
  bool isLoading = true;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    fetchData();
  }

  Future<void> fetchData() async {
    inx = ModalRoute
        .of(context)
        ?.settings
        .arguments as int?;
    if (inx != null) {
      categories = await call.fetchAllCategories();
      titleTxt = categories[inx!].name;
      if (categories.isNotEmpty) {
        foods = await call.fetchAllFoods(categories[inx!].keys);
        titleTxt = categories[inx!].name;
      }
      setState(() {
        isLoading = false;
      });
    }
  }


  @override
  Widget build(BuildContext context) {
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
          : foods.isEmpty
          ? Center(child: Image.asset('assets/images/oops.png', scale: 4,))
          : GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 8.0,
          mainAxisSpacing: 8.0,
        ),
        padding: const EdgeInsets.all(8.0),
        itemCount: foods.length, // Corrected to use foods.length
        itemBuilder: (context, index) {
          return ItemsCard(
            iconData: FaIcon(FontAwesomeIcons.solidEdit),
            onPress: () {
                _showEditFoodDialog(index,
                    context, foods[index], (
                    updatedFood) {
                  setState(() {
                    foods[index] = updatedFood['name'];
                    foods[index] = updatedFood['image'];
                    foods[index] = updatedFood['description'];
                    foods[index] = updatedFood['price'];
                    foods[index] = updatedFood['discount'];
                  });
                });
              },
            foodItem: foods[index],
            index: index,
            keys: categories[inx!].keys.toString(),
          );
        },
      ),
    );
  }
}
