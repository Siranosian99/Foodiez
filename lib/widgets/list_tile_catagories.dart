import 'package:flutter/material.dart';
import '../constants/route_names.dart';
import '../firebase/firebase_service_call.dart';

class ListTileCategories extends StatefulWidget {
  final String keys;
  final String src;
  final String ctgry;
  final VoidCallback? onTap;

  ListTileCategories({
    super.key,
    required this.src,
    required this.ctgry,
    required this.keys, this.onTap,
  });

  @override
  State<ListTileCategories> createState() => _ListTileCategoriesState();
}

class _ListTileCategoriesState extends State<ListTileCategories> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: GestureDetector(
        onLongPress: widget.onTap,
        child: Card(
          elevation: 4.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(15.0),
                ),
                child: Image.network(
                  widget.src,
                  width: double.infinity,
                  height: 180,
                  fit: BoxFit.cover,
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(12.0),
                child: Container(
                  padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 16), // Adjust padding
                  decoration: BoxDecoration(
                    color: Colors.black, // Background color
                    borderRadius: BorderRadius.circular(8), // Optional rounded corners
                  ),
                  child: Text(
                    widget.ctgry,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.amber, // Change text color for contrast
                    ),
                    textAlign: TextAlign.center,
                  ),
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
