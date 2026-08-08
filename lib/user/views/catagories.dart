import 'package:flutter/material.dart';
import 'package:foodiez/user/viewmodels/auth_provider.dart';
import 'package:foodiez/user/viewmodels/category_provider.dart';
import 'package:foodiez/user/widgets/tabbar.dart';
import 'package:provider/provider.dart';
import '../../core/constants/route_names.dart';
import '../widgets/list_tile_catagories.dart';

class Catagories extends StatefulWidget {
  const Catagories({super.key});

  @override
  State<Catagories> createState() => _CatagoriesState();
}

class _CatagoriesState extends State<Catagories> {

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<UserAuthProvider>();
      return Scaffold(
        key: _scaffoldKey,
        drawer: MyDrawer(
          name: provider.user_name,
        ),
        body: Consumer<CategoryProvider>(builder: (context, provider, child) {
          return GestureDetector(
            onLongPress: () {
              _scaffoldKey.currentState?.openDrawer();
            },
            child: ListView.builder(
              itemBuilder: (context, index) => GestureDetector(
                onTap: () {
                  Navigator.pushNamed(context, RouteNames.insideCatagories,
                      arguments: provider.categories[index].keys);
                },
                child: ListTileCategories(
                  src: provider.categories[index].image.toString(),
                  ctgry: provider.categories[index].name.toString(),
                  keys: provider.categories[index].keys.toString(),
                ),
              ),
              itemCount: provider.categories.length,
            ),
      );
    }));
  }
}


