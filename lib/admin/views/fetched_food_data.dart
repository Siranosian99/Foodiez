import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/admin/widgets/items_list.dart';
import 'package:foodiez/user/viewmodels/admin_crud_provider.dart';
import 'package:foodiez/user/viewmodels/category_provider.dart';
import 'package:provider/provider.dart';

import '../../core/constants/my_texts.dart';
part '../viewmodels/add_categories_dialog.dart';
class FetchedCatagories extends StatefulWidget {
  const FetchedCatagories({super.key});

  @override
  State<FetchedCatagories> createState() => _FetchedCatagoriesState();
}

class _FetchedCatagoriesState extends State<FetchedCatagories> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:Text(MyTexts.foodData),
        actions: [IconButton(onPressed: (){
          _showAddCategoriesDialog("3", context);
        }, icon: FaIcon(FontAwesomeIcons.solidPlusSquare))],
      ),
      body:ItemsList());
  }
}
