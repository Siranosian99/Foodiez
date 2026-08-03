import 'package:firebase_auth/firebase_auth.dart';

import 'package:flutter/material.dart';
import 'package:flutter_offline/flutter_offline.dart';
import 'package:foodiez/constants/my_texts.dart';
import 'package:foodiez/constants/my_sizes.dart';
import 'package:foodiez/firebase/firebase_service_call.dart';
import 'package:foodiez/screens/catagories.dart';
import 'package:foodiez/widgets/login_button.dart';
import 'package:foodiez/widgets/signup_button.dart';

import '../constants/route_names.dart';
import '../methods/subscribe_topic_mixin.dart';
import '../widgets/login_textForm_field.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> with TopicMixin{


  @override
  Widget build(BuildContext context) {
    final _formKey = GlobalKey<FormState>();
    FirebaseCall call=FirebaseCall();
    TextEditingController userNController = TextEditingController();
    TextEditingController emailController = TextEditingController();
    TextEditingController passController = TextEditingController();
    TextEditingController phoneController = TextEditingController();
    void clearTxtFields(){
      userNController.clear();
      emailController.clear();
      passController.clear();
      phoneController.clear();
    }
    bool check = call.checker;
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title: Text(MyTexts.signUp),
      ),
      body: Form(
        key: _formKey,
        child: OfflineBuilder(
          connectivityBuilder: (
            BuildContext context,
            List<ConnectivityResult> connectivity,
            Widget child,
          ) {
            final bool connected =
                !connectivity.contains(ConnectivityResult.none);

            return connected
                ? Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                      children: [
                        SizedBox(height: MySizes.sizedBoxBTF),
                        LoginTextformField(validator: (value){
                          if( value == null|| value.isEmpty){
                            return "UserName is required";
                          }
                          return null;
                        }, labelText: MyTexts.enterUname, ktype: TextInputType.text,controller:userNController,),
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
                          Btext: MyTexts.signUpButtonTxt,
                          onPressed: () {
                            if (_formKey.currentState!.validate()) {
                              FirebaseCall().createAccount(
                                emailController.text,
                                passController.text,
                                phoneController.text,
                                userNController.text,
                              );
                            }
                            // FirebaseCall().verifyOTP(phoneController.text,phoneController.text, "111111");
                            // await FirebaseAuth.instance.verifyPhoneNumber(
                            //   phoneNumber:phoneController.text,
                            //   verificationCompleted: (PhoneAuthCredential credential) {},
                            //   verificationFailed: (FirebaseAuthException e) {},
                            //   codeSent: (String verificationId, int? resendToken) {},
                            //   codeAutoRetrievalTimeout: (String verificationId) {},
                            // );
                          },
                        ),
                        // TextButton(
                        //   onPressed: () {
                        //     // Your action
                        //   },
                        //   style: TextButton.styleFrom(
                        //     backgroundColor: Colors
                        //         .transparent, // Make sure the background is transparent
                        //   ),
                        //   child: Text(
                        //     MyTexts().resetPassword,
                        //     style: const TextStyle(
                        //       color: Colors.blue,
                        //       // Text color
                        //       decoration: TextDecoration.underline,
                        //       // Underline the text
                        //       decorationColor: Colors.blue,
                        //       // Set underline color if needed
                        //       decorationThickness:
                        //           2.0, // Optional: control underline thickness
                        //     ),
                        //   ),
                        // ), // resetButton
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            TextButton(onPressed: (){
                              print(check);
                            }, child: Text("fac eu")),
                            Text(MyTexts.haveAccount),
                            SignupButton(
                              onPressed: () {
                                if (check == true) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text('Verify Email')),
                                  );
                                  clearTxtFields();
                                } else {
                                  Navigator.pushReplacementNamed(
                                    context,
                                    RouteNames.login,
                                  );
                                  clearTxtFields();
                                }
                              },
                              childs: MyTexts.loginButtonTxt, style:   TextStyle(
            color: Colors.blue,
            decoration: TextDecoration.underline,
            decorationThickness: 2,
            fontSize: 16,
            ),),
                          ],
                        ),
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
                                blurRadius: 5.0, // Soft blur effect
                                color: Colors.black.withOpacity(0.5),
                                offset: Offset(3.0, 3.0), // Shadow offset
                              ),
                            ],
                            letterSpacing: 2.0, // Adds spacing between letters
                          ),
                          textAlign: TextAlign.center,
                        )
                      ],
                    ),
                  );
          },
          child: const SizedBox.shrink(), // Fallback child widget
        ),
      ),
    );
  }
}
