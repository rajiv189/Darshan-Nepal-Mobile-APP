// ignore_for_file: prefer_const_constructors, sized_box_for_whitespace, prefer_const_literals_to_create_immutables, non_constant_identifier_names, unused_local_variable, unnecessary_import, no_leading_underscores_for_local_identifiers, unused_element, avoid_print, unused_import, duplicate_import

import 'package:darshannepal/common_widget/custom_textfield.dart';
import 'package:darshannepal/common_widget/our_button.dart';
import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/consts/images.dart';
import 'package:darshannepal/consts/strings.dart';
import 'package:darshannepal/consts/styles.dart';
import 'package:darshannepal/controller/auth_controller.dart';
import 'package:darshannepal/screens/Auth_screen/login_screen.dart';
import 'package:darshannepal/screens/Auth_screen/model/login_model.dart';
import 'package:darshannepal/screens/Auth_screen/model/registration_Model.dart';
import 'package:darshannepal/services/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

final TextEditingController _emailController = TextEditingController();
final TextEditingController _passwordController = TextEditingController();
final TextEditingController _usernameController = TextEditingController();
final TextEditingController _confpasswordController = TextEditingController();

// class SignupScreen extends StatelessWidget {
//   SignupScreen({super.key});
//   final authController = Get.put(AuthController());

//   @override
//   Widget build(BuildContext context) {
//     final ScreenHeight = MediaQuery.of(context).size.height;
//     final ScreenWidth = MediaQuery.of(context).size.width;
//     return Scaffold(
//       resizeToAvoidBottomInset: false,
//       backgroundColor: fontGrey,
//       body: SingleChildScrollView(
//         scrollDirection: Axis.vertical,
//         physics: BouncingScrollPhysics(),
//         child: SafeArea(
//           child: Center(
//             child: Padding(
//               padding: EdgeInsets.all(12),
//               child: Column(
//                 children: [
//                   Padding(
//                     padding: EdgeInsets.only(top: 40),
//                     child: Container(
//                       height: 150,
//                       width: 150,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(10),
//                         color: whiteColor,
//                         gradient: LinearGradient(
//                           begin: Alignment.topCenter,
//                           end: Alignment.center,
//                           colors: [
//                             const Color.fromARGB(255, 182, 148, 233),
//                             Colors.white,
//                           ],
//                         ),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black12,
//                             blurRadius: 20,
//                             offset: Offset(0, 8),
//                           )
//                         ],
//                       ),
//                       child: Center(
//                         child: Image.asset(
//                           icAppLogo,
//                           height: 150,
//                           width: 150,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(
//                     height: 20,
//                   ),

//                   Text(
//                     'Nepal Darshan',
//                     style: TextStyle(
//                       fontFamily: bold,
//                       fontSize: 30,
//                       color: whiteColor,
//                     ),
//                   ),
//                   SizedBox(
//                     height: 5,
//                   ),
//                   Text(
//                     'Please enter your details to sign Up',
//                     style: TextStyle(color: whiteColor),
//                   ),

//                   SizedBox(
//                     height: 10,
//                   ),

//                   // for divider

//                   Divider(),
//                   SizedBox(
//                     height: 5,
//                   ),

//                   // for text field

//                   Container(
//                     padding: EdgeInsets.all(16),
//                     decoration: BoxDecoration(
//                       color: darkFontGrey,
//                       borderRadius: BorderRadius.all(Radius.circular(8)),
//                     ),
//                     child: Column(
//                       children: [
//                         CustomTextField(
//                           hint: nameHint,
//                           title: name,
//                           controller: _usernameController,
//                         ),
//                         CustomTextField(
//                           hint: emailHint,
//                           title: email,
//                           controller: _emailController,
//                         ),
//                         CustomTextField(
//                           hint: passwordHint,
//                           title: password,
//                           controller: _passwordController,
//                           suffixIcon: Icon(
//                             Icons.visibility_off,
//                             size: 15,
//                           ),
//                         ),
//                         CustomTextField(
//                           hint: confpasswordHint,
//                           title: confpassword,
//                           controller: _confpasswordController,
//                           suffixIcon: Icon(
//                             Icons.visibility_off,
//                             size: 15,
//                           ),
//                         ),
//                         SizedBox(
//                           height: 10,
//                         ),
//                         Container(
//                           width: ScreenWidth - 50,
//                           child: Obx(
//                             () => authController.isLoading.value
//                                 ? const Center(
//                                     child: CircularProgressIndicator(
//                                       backgroundColor: Colors.red,
//                                       valueColor: AlwaysStoppedAnimation<Color>(
//                                           Colors.white),
//                                     ),
//                                   )
//                                 : OurButton(
//                                     color: Colors.blue,
//                                     title: signup,
//                                     textcolor: whiteColor,
//                                     onpress: () {
//                                       //Get.to(() => LoginScreen());
//                                       RegistrationModel model =
//                                           RegistrationModel(
//                                               password:
//                                                   _passwordController.text,
//                                               username:
//                                                   _usernameController.text,
//                                               email: _emailController.text);
//                                       String data =
//                                           registrationModelToJson(model);
//                                       //print(data);
//                                       authController.registerFunc(
//                                           data, context);
//                                       print("Sending to server: $data");
//                                       print(
//                                           "Saved user data: ${Storage().getString('userData')}");
//                                     }),
//                           ),
//                         ),
//                         SizedBox(
//                           height: 2,
//                         ),
//                         Row(
//                           children: [
//                             Text(
//                               "Already have an account?",
//                               style: TextStyle(color: whiteColor),
//                             ),
//                             TextButton(
//                               onPressed: () {
//                                 Get.to(() => LoginScreen());
//                               },
//                               child: Text(
//                                 'Sign in',
//                                 style: TextStyle(color: redColor),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
// }

// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:your_project_name/constants/colors.dart'; // Add your own color constants
// import 'package:your_project_name/controllers/auth_controller.dart';
// import 'package:your_project_name/models/registration_model.dart';
// import 'package:your_project_name/widgets/custom_textfield.dart';
// import 'package:your_project_name/widgets/our_button.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final authController = Get.put(AuthController());

  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confpasswordController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: fontGrey,
      body: SafeArea(
        child: Stack(
          children: [
            SizedBox(
              height: screenHeight,
              width: screenWidth,
              child: Image.asset(
                "assets/login_background.png",
                fit: BoxFit.cover,
              ),
            ),

// Dark overlay
            Container(
              height: screenHeight,
              width: screenWidth,
              color: Colors.black.withOpacity(0.5),
            ),

            SingleChildScrollView(
              padding: const EdgeInsets.all(12),
              child: Center(
                child: Column(
                  children: [
                    const SizedBox(height: 40),
                    Image.asset(
                      icAppLogo,
                      height: 100,
                    ),
                    const SizedBox(height: 20),
                    const Text(
                      'Nepal Darshan',
                      style: TextStyle(
                        fontFamily: 'bold',
                        fontSize: 28,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Please enter your details to sign up',
                      style: TextStyle(color: Colors.white70),
                    ),
                    const SizedBox(height: 20),
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: Colors.white30),
                      ),
                      child: Column(
                        children: [
                          CustomTextField(
                            hint: 'Enter your name',
                            title: 'Full Name',
                            controller: _usernameController,
                          ),
                          CustomTextField(
                            hint: 'Enter your email',
                            title: 'Email',
                            controller: _emailController,
                          ),
                          CustomTextField(
                            hint: 'Enter your password',
                            title: 'Password',
                            controller: _passwordController,
                            obscureText: !_isPasswordVisible,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Colors.grey,
                              ),
                              onPressed: () {
                                setState(() =>
                                    _isPasswordVisible = !_isPasswordVisible);
                              },
                            ),
                          ),
                          CustomTextField(
                            hint: 'Confirm your password',
                            title: 'Confirm Password',
                            controller: _confpasswordController,
                            obscureText: !_isConfPasswordVisible,
                            suffixIcon: IconButton(
                              icon: Icon(
                                _isConfPasswordVisible
                                    ? Icons.visibility
                                    : Icons.visibility_off,
                                color: Colors.grey,
                              ),
                              onPressed: () {
                                setState(() => _isConfPasswordVisible =
                                    !_isConfPasswordVisible);
                              },
                            ),
                          ),
                          const SizedBox(height: 20),
                          Obx(
                            () => authController.isLoading.value
                                ? const CircularProgressIndicator(
                                    backgroundColor: Colors.red,
                                    valueColor: AlwaysStoppedAnimation<Color>(
                                        Colors.white),
                                  )
                                : OurButton(
                                    color: Colors.blue,
                                    title: 'Sign Up',
                                    textcolor: Colors.white,
                                    onpress: () {
                                      final model = RegistrationModel(
                                        password: _passwordController.text,
                                        username: _usernameController.text,
                                        email: _emailController.text,
                                      );
                                      final data =
                                          registrationModelToJson(model);
                                      authController.registerFunc(
                                          data, context);
                                    },
                                  ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Text(
                                "Already have an account?",
                                style: TextStyle(color: Colors.white),
                              ),
                              TextButton(
                                onPressed: () {
                                  Get.to(() => const LoginScreen());
                                },
                                child: const Text(
                                  'Sign in',
                                  style: TextStyle(color: Colors.black),
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
