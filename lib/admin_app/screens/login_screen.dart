import 'package:flutter/material.dart';
import 'package:foodiez/constants/route_names.dart';
import 'package:foodiez/firebase/firebase_service_call.dart';
import 'package:foodiez/methods/navigator_method.dart';
import 'package:foodiez/widgets/login_button.dart';
import 'package:foodiez/widgets/login_textForm_field.dart';
import '../../constants/my_sizes.dart';

import '../../constants/my_texts.dart';
import '../../widgets/signup_button.dart';
class AdminLogin extends StatefulWidget {
  const AdminLogin({super.key});

  @override
  State<AdminLogin> createState() => _AdminLoginState();
}

class _AdminLoginState extends State<AdminLogin> with NavigatorMixin {
  FirebaseCall _call=FirebaseCall();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwController = TextEditingController();
  void login(){
    replaceWith(RouteNames.adminCreate);
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
        title:Text(MyTexts().adminPanel),
      ),
      body: Padding(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            SizedBox(height: MySizes().sizedBoxBTF),
            LoginTextformField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Email is required";
                } else if (!RegExp(
                    r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$')
                    .hasMatch(value)) {
                  return "Enter a valid email";
                }
                return null;
              },
              labelText: MyTexts().enterEmail,
              controller: emailController,
              ktype: TextInputType.emailAddress,
            ),
            SizedBox(height: MySizes().sizedBoxBTF),
            LoginTextformField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Password is required";
                } else if (value.length < 6) {
                  return "Password must be at least 6 characters";
                }
                return null;
              },
              labelText: MyTexts().enterPassword,
              controller: passwController,
              ktype: TextInputType.visiblePassword,
              obscureText: true,
            ),
            SizedBox(height: MySizes().sizedBoxBTF),
            LoginButton(Btext: "Login", onPressed: (){
              _call.loginAdminAccount(emailController.text, passwController.text, context);
            }),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(MyTexts().dontHaveAccount),
                SignupButton(onPressed:login, childs: "Sign Up")
              ],
            ),

          ],
        ),
      ),
    );
  }
}
