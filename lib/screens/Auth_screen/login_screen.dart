// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, non_constant_identifier_names, sized_box_for_whitespace, unnecessary_import, unused_import, no_leading_underscores_for_local_identifiers, unused_local_variable, avoid_print, must_be_immutable, duplicate_import, depend_on_referenced_packages

import 'dart:convert';

import 'package:darshannepal/common_widget/custom_textfield.dart';
import 'package:darshannepal/common_widget/home_button.dart';
import 'package:darshannepal/common_widget/our_button.dart';
import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/consts/images.dart';
import 'package:darshannepal/consts/lists.dart';
import 'package:darshannepal/consts/strings.dart';
import 'package:darshannepal/consts/styles.dart';
import 'package:darshannepal/controller/auth_controller.dart';
import 'package:darshannepal/screens/Auth_screen/model/login_model.dart';
import 'package:darshannepal/screens/Auth_screen/signup_screen.dart';
import 'package:darshannepal/screens/Home_screen/home_screen1.dart';
import 'package:darshannepal/screens/forget_password/resetpasswordconfirm.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final authController = Get.find<AuthController>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool rememberMe = false;
  bool _isPasswordVisible = false;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          // Background Image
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

          // Main Content
          SingleChildScrollView(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 24, vertical: 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Logo
                  Image.asset(
                    icAppLogo,
                    height: 100,
                  ),
                  const SizedBox(height: 20),

                  const Text(
                    ' Darshan Nepal',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Your ultimate tourist guide',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(height: 30),

                  // Glassmorphic Login Form
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: BackdropFilter(
                      filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border:
                              Border.all(color: Colors.white.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Login",
                              style: TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            const SizedBox(height: 15),
                            CustomTextField(
                              hint: "Enter your username",
                              title: name,
                              controller: _usernameController,
                            ),
                            CustomTextField(
                              hint: "Enter your password",
                              title: password,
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
                                  setState(() {
                                    _isPasswordVisible = !_isPasswordVisible;
                                  });
                                },
                              ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Checkbox(
                                      value: rememberMe,
                                      onChanged: (value) {
                                        setState(() {
                                          rememberMe = value ?? false;
                                        });
                                      },
                                      checkColor: Colors.white,
                                      activeColor: Colors.blue,
                                    ),
                                    const Text(
                                      "Remember me",
                                      style: TextStyle(color: Colors.white),
                                    ),
                                  ],
                                ),
                                TextButton(
                                  onPressed: () {
                                    Get.to(() =>
                                        const ForgotPasswordRequestScreen());
                                  },
                                  child: const Text(
                                    "Forgot Password?",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 10),
                            Obx(
                              () => authController.isLoading.value
                                  ? const Center(
                                      child: CircularProgressIndicator())
                                  : SizedBox(
                                      width: double.infinity,
                                      child: OurButton(
                                        title: "L o g i n",
                                        onpress: () {
                                          final model = LoginModel(
                                            username: _usernameController.text,
                                            password: _passwordController.text,
                                          );
                                          final data = loginModelToJson(model);
                                          authController.loginFunc(
                                              data, context);
                                        },
                                        color: Colors.blue,
                                        textcolor: Colors.white,
                                      ),
                                    ),
                            ),
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text(
                                  "Don't have an account?",
                                  style: TextStyle(color: Colors.white),
                                ),
                                TextButton(
                                  onPressed: () {
                                    Get.to(() => SignupScreen());
                                  },
                                  child: const Text(
                                    "Create account",
                                    style: TextStyle(color: redColor),
                                  ),
                                ),
                              ],
                            )
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
