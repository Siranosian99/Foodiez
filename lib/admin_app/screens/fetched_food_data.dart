import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/admin_app/widgets/items_list.dart';
import 'package:foodiez/constants/my_texts.dart';

import '../../firebase/firebase_service_call.dart';
part '../method/add_categories_dialog.dart';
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
        title:Text(MyTexts().foodData),
        actions: [IconButton(onPressed: (){
          _showAddCatagoriesDialog("3", context);
        }, icon: FaIcon(FontAwesomeIcons.solidPlusSquare))],
      ),
      body:ItemsList());
  }
}
