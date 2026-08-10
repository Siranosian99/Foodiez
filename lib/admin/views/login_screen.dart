import 'package:flutter/material.dart';
import 'package:foodiez/user/viewmodels/admin_crud_provider.dart';
import 'package:foodiez/user/viewmodels/auth_provider.dart';
import 'package:foodiez/user/viewmodels/navigator_method.dart';
import 'package:foodiez/user/widgets/login_button.dart';
import 'package:foodiez/user/widgets/login_textForm_field.dart';
import 'package:provider/provider.dart';
import '../../core/constants/my_sizes.dart';
import '../../core/constants/my_texts.dart';
import '../../core/constants/route_names.dart';
import '../../user/widgets/signup_button.dart';

class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key});

  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> with NavigatorMixin {
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();

  void login() {
    replaceWith(RouteNames.adminCreate);
  }

  @override
  void dispose() {
    super.dispose();
    emailController.dispose();
    passController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(MyTexts.adminPanel),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Expanded(
          child: Column(
            children: [
              SizedBox(height: MySizes.sizedBoxBTF),
              LoginTextformField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Email is required";
                  } else if (!RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                      .hasMatch(value)) {
                    return "Enter a valid email";
                  }
                  return null;
                },
                labelText: MyTexts.enterEmail,
                controller: emailController,
                ktype: TextInputType.emailAddress,
              ),
              SizedBox(height: MySizes.sizedBoxBTF),
              LoginTextformField(
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "Password is required";
                  } else if (value.length < 6) {
                    return "Password must be at least 6 characters";
                  }
                  return null;
                },
                labelText: MyTexts.enterPassword,
                controller: passController,
                ktype: TextInputType.visiblePassword,
                obscureText: true,
              ),
              SizedBox(height: MySizes.sizedBoxBTF),
              LoginButton(
                  Btext: "Login",
                  onPressed: () async {
                    await context.read<AdminCrudProvider>().loginAdminAccount(
                        emailController.text, passController.text, context);
                    emailController.dispose();
                    passController.dispose();
                  }),
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(MyTexts.dontHaveAccount),
                  SignupButton(
                    onPressed: login,
                    childs: "Sign Up",
                    style: TextStyle(
                      color: Colors.blue,
                      decoration: TextDecoration.underline,
                      decorationThickness: 2,
                      fontSize: 16,
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
