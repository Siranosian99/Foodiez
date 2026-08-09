part of '../views/user_screen.dart';
void _showEditUsersDialog(BuildContext context, int index, UserModel user) {
  TextEditingController nameController = TextEditingController(text: user.uName);
  TextEditingController emailController = TextEditingController(text: user.email);
  TextEditingController phoneController = TextEditingController(text: user.phone);
  TextEditingController passwordController = TextEditingController(text: user.password);
  TextEditingController tokenController = TextEditingController(text: user.uToken);
  TextEditingController idController = TextEditingController(text: user.uid);


  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(20))),
    builder: (context) {
      return Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 20,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 16),

              // Username
              buildTextField("Username", nameController),

              // Email
              buildCopyableTextField(context, "Email", emailController),

              // Phone Number
              buildCopyableTextField(context, "Phone Number", phoneController),

              // Password
              buildPasswordField("Password", passwordController),

              // Token
              buildCopyableTextField(context, "Token", tokenController,readOnly: true),

              // User ID (Read-only)
              buildCopyableTextField(context, "User ID", idController, readOnly: true),

              SizedBox(height: 20),
              Divider(),

              // Save & Delete Buttons
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Delete Button
                  TextButton.icon(
                    onPressed: ()async {
                     await context.read<UserAuthProvider>().deleteUser(index);
                     if (context.mounted) {
                       Navigator.pop(context);
                     }
                    },
                    icon: Icon(Icons.delete, color: Colors.red),
                    label: Text("Delete", style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
                  ),

                  // Save Button
                  ElevatedButton.icon(
                    onPressed: ()async {
                     await context.read<UserAuthProvider>().updateUser(index, emailController.text, passwordController.text, phoneController.text, nameController.text);
                      emailController.dispose();
                      passwordController.dispose();
                      phoneController.dispose();
                      nameController.dispose();
                     if (context.mounted) {
                       Navigator.pop(context);
                     }
                    },
                    icon: Icon(Icons.save),
                    label: Text("Save"),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      );
    },
  );
}



