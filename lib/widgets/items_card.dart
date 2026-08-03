import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/data/models/food_model.dart';
import 'package:provider/provider.dart';
import '../firebase/firebase_service_call.dart';
import '../methods/shared_prefences.dart';
import '../state_management/provider.dart';
import 'popup_details.dart';

class ItemsCard extends StatelessWidget {
  final int index;
  final String keys;
  final VoidCallback onPress;
  final Widget iconData;
  final FoodModel foodItem;

  ItemsCard({
    super.key,
    required this.index,
    required this.keys,
    required this.onPress,
    required this.iconData,
    required this.foodItem,
  });

  final FirebaseCall call = FirebaseCall();
  SharedPrefHelper sharedPrefHelper = SharedPrefHelper();

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<FoodProvider>(context);
    return GestureDetector(
      onTap: () {
        showBurgerDetails(
          context,
          foodItem.description,
          foodItem.name,
          foodItem.image,
        );
      }, // Show popup on card press
      child: Card(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 6.0,
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            // Background image
            Positioned.fill(
              child: Image.network(
                foodItem.image,
                fit: BoxFit.cover,
              ),
            ),
            // Overlay
            Container(
              color: Colors.black.withOpacity(0.4),
            ),
            // Text and Buttons
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Title
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Text(
                      foodItem.name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                IconButton(
                  onPressed:onPress,
                  icon: iconData,
                  color: Colors.white,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
