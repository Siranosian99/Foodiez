import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:foodiez/constants/my_texts.dart';
import 'package:foodiez/data/models/catagory_model.dart';
import 'package:foodiez/firebase/firebase_services.dart';
import 'package:foodiez/methods/fetch_data_byUID_mixin.dart';
import 'package:foodiez/widgets/tabbar.dart';

import '../constants/route_names.dart';
import '../firebase/firebase_service_call.dart';
import '../methods/getToken.dart';
import '../methods/shared_prefences.dart';
import '../widgets/list_tile_catagories.dart';

class Catagories extends StatefulWidget {
  const Catagories({super.key});

  @override
  State<Catagories> createState() => _CatagoriesState();
}

class _CatagoriesState extends State<Catagories> with fetchUserById {
  List<CategoryModel> categories = [];
  FirebaseCall call = FirebaseCall();

@override
  void didChangeDependencies() {
    super.didChangeDependencies();
    fetchCategories();
    fetchDataByUid();}

  void fetchCategories() async {
    categories = await call.fetchAllCategories();
    setState(() {
      categories;
    });
  }

  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: _scaffoldKey,
      drawer: MyDrawer(name: userName,),
      body: GestureDetector(
        onLongPress: (){
          _scaffoldKey.currentState?.openDrawer();
        },
        child: ListView.builder(
          itemBuilder: (context, index) =>GestureDetector(
            onTap: (){
              Navigator.pushNamed(context, RouteNames.insideCatagories,
                  arguments:index );
            },
            child: ListTileCategories(
              src: categories[index].image.toString(),
              ctgry: categories[index].name.toString(),
              keys:categories[index].keys.toString(),
            ),
          ),
          itemCount: categories.length,
        ),
      ),
    );
  }
}
