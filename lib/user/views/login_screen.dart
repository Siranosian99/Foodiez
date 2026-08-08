import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:foodiez/user/repository/auth_repository.dart';
import 'package:foodiez/user/viewmodels/auth_provider.dart';

import 'package:foodiez/user/views/catagories.dart';
import 'package:foodiez/user/widgets/login_button.dart';
import 'package:foodiez/user/widgets/signup_button.dart';
import 'package:provider/provider.dart';

import '../../core/constants/my_sizes.dart';
import '../../core/constants/my_texts.dart';
import '../../core/constants/route_names.dart';
import '../widgets/login_textForm_field.dart';

class LoginSignup extends StatefulWidget {
  const LoginSignup({super.key});

  @override
  State<LoginSignup> createState() => _LoginSignupState();
}

class _LoginSignupState extends State<LoginSignup> {
  bool check = (FirebaseAuth.instance.currentUser != null) &&
      (FirebaseAuth.instance.currentUser!.emailVerified);
  final formKey = GlobalKey<FormState>();
  TextEditingController emailController = TextEditingController();
  TextEditingController passController = TextEditingController();
  TextEditingController phoneController = TextEditingController();

  void clearTxtFields() {
    emailController.clear();
    passController.clear();
    phoneController.clear();
  }

  @override
  void dispose() {
    emailController.dispose();
    passController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.amber,
        centerTitle: true,
        title: check
            ? Text(MyTexts.chooseCategory,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                ))
            : Text(MyTexts.loginTitle,
                style: TextStyle(
                  fontWeight: FontWeight.w600,
                )),
      ),
      body: Form(
        key: formKey,
        child: OfflineBuilder(
          connectivityBuilder: (
            BuildContext context,
            List<ConnectivityResult> connectivity,
            Widget child,
          ) {
            final bool connected =
                !connectivity.contains(ConnectivityResult.none);

            return connected
                ? check
                    ? const Catagories()
                    : Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Column(
                          children: [
                            SizedBox(height: MySizes.sizedBoxBTF),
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
                            LoginTextformField(
                              validator: (value) {
                                // Regex to validate phone number
                                if (value == null || value.isEmpty) {
                                  return "Phone number is required";
                                } else if (!RegExp(r'^\+?[0-9]{10,15}$')
                                    .hasMatch(value)) {
                                  return "Enter a valid phone number";
                                }
                                return null;
                              },
                              labelText: MyTexts.enterphone,
                              controller: phoneController,
                              ktype: TextInputType.phone,
                            ),
                            SizedBox(height: MySizes.sizedBoxBTF),
                            LoginButton(
                              Btext: MyTexts.loginButtonTxt,
                              onPressed: () async {
                                if (formKey.currentState!.validate()) {
                                  await context
                                      .read<UserAuthProvider>()
                                      .loginAccount(
                                        emailController.text,
                                        passController.text,
                                        context,
                                      );
                                }
                              },
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(MyTexts.dontHaveAccount),
                                SignupButton(
                                  onPressed: () {
                                    Navigator.pushReplacementNamed(
                                      context,
                                      RouteNames.signUp,
                                    );
                                    clearTxtFields();
                                  },
                                  childs: MyTexts.signUpButtonTxt,
                                  style: TextStyle(
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                    decorationThickness: 2,
                                    fontSize: 16,
                                  ),
                                ),
                              ],
                            ),
                            TextButton(
                                onPressed: () {
                                  Navigator.pushNamed(
                                      context, RouteNames.resetPassword);
                                },
                                child: Text(
                                  MyTexts.resetPassword,
                                  style: TextStyle(
                                    color: Colors.blue,
                                    decoration: TextDecoration.underline,
                                    decorationThickness: 2,
                                    fontSize: 16,
                                  ),
                                )),
                          ],
                        ),
                      )
                : Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Image.asset(
                          'assets/images/noWifi.png',
                          scale: 3,
                        ), // Path to the image
                        Text(
                          MyTexts.noWifi,
                          style: TextStyle(
                            fontFamily: 'ComicSans',
                            // Use a cartoonish font
                            fontSize: 24,
                            // Larger text size
                            fontWeight: FontWeight.bold,
                            color: Colors.orange,
                            // Vibrant color
                            shadows: [
                              Shadow(
                                blurRadius: 5.0,
                                color: Colors.black.withValues(alpha: 0.5),
                                offset: Offset(3.0, 3.0),
                              ),
                            ],
                            letterSpacing: 2.0,
                          ),
                          textAlign: TextAlign.center,
                        )
                      ],
                    ),
                  );
          },
          child: const SizedBox.shrink(),
        ),
      ),
    );
  }
}
