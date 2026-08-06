import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:foodiez/user/repository/auth_repository.dart';
import 'package:foodiez/user/viewmodels/auth_provider.dart';
import 'package:provider/provider.dart';


import '../../core/constants/my_texts.dart';
import '../../core/constants/route_names.dart'; // Import the package

class MyDrawer extends StatelessWidget {

  String name;
  MyDrawer({required this.name});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Column(
        children: [
         DrawerHeader(
            decoration: BoxDecoration(
              color: Colors.blue,
            ),
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundImage:NetworkImage('https://cdn-icons-png.flaticon.com/512/3135/3135715.png'),
                ),
                SizedBox(height: 10),
                Text(
                  name,
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
              ],
            ),
          ),
          ListTile(
            leading: Icon(Icons.settings),
            title: Text(MyTexts.settings),
            onTap: () {
            },
          ),
          ListTile(
            leading: Icon(Icons.history),
            title: Text(MyTexts.previousOrder),
            onTap: () {
              Navigator.pushNamed(context, RouteNames.prevoiusOrder);
            },
          ),
          ListTile(
            leading: FaIcon(FontAwesomeIcons.signOut),
            title: Text(MyTexts.signOut),
            onTap: () {
             context.read<UserAuthProvider>().signOut(context);
            },
          ),
          Spacer(),
          // Social Media Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: FaIcon(FontAwesomeIcons.facebook, color: Colors.blue),
                onPressed: () {
                  // Navigate to Facebook
                },
              ),
              IconButton(
                icon: FaIcon(FontAwesomeIcons.tiktok, color: Colors.lightBlue),
                onPressed: () {
                  // Navigate to Twitter
                },
              ),
              IconButton(
                icon: FaIcon(FontAwesomeIcons.instagram, color: Colors.purple),
                onPressed: () {
                  // Navigate to Instagram
                },
              ),
            ],
          ),
          Divider(),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton.icon(
              icon: Icon(Icons.phone),
              label: Text('Contact Company'),
              onPressed: () {
                // Call the company
              },
            ),
          ),
          Text(
            'Company Number: +1 123 456 7890',
            style: TextStyle(fontSize: 14, color: Colors.grey),
          ),
          SizedBox(height: 10),
        ],
      ),
    );
  }
}

