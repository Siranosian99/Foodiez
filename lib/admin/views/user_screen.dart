import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:foodiez/models/user_model.dart';
import 'package:foodiez/user/viewmodels/auth_provider.dart';
import 'package:provider/provider.dart';

import '../widgets/buildCopyableTextField.dart';
import '../widgets/buildPasswordField.dart';
import '../widgets/buildPasswordRow.dart';
import '../widgets/buildRow.dart';
import '../widgets/build_textField.dart';
part '../viewmodels/edit_user_dialog.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {

  @override

  @override
  Widget build(BuildContext context) {
    return Scaffold(
          appBar: AppBar(title: Text("User List")),
          body: Consumer<UserAuthProvider>(
            builder: (context,provider,child){
              return ListView.builder(
                itemCount: provider.users.length,
                itemBuilder: (context, index) {
                  var user = provider.users[index];

                  return GestureDetector(
                    onTap: ()=>_showEditUsersDialog(context, index, user),
                    child: Card(
                      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                        side: BorderSide(color: Colors.grey.shade300),
                      ),
                      child: Padding(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            ListTile(
                              contentPadding: EdgeInsets.zero,
                              leading: CircleAvatar(
                                backgroundColor: Colors.blueAccent,
                                child: Icon(Icons.person, color: Colors.white),
                              ),
                              title: Text(user.uName,
                                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                              subtitle: Text(user.email ?? "No Email",
                                  style: TextStyle(color: Colors.grey[700])),
                              trailing: IconButton(
                                icon: Icon(Icons.copy, color: Colors.blue),
                                onPressed: () {
                                  Clipboard.setData(ClipboardData(text: user.email!));
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text("Email copied!")),
                                  );
                                },
                              ),
                            ),
                            Divider(),
                            buildRow("Id", user.uid, Icons.info),
                            buildRow("Phone:", user.phone, Icons.phone),
                            buildPasswordRow("Password:", user.password),
                            buildPasswordRow("Token:", user.uToken),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              );
      },
          ));
  }
}


