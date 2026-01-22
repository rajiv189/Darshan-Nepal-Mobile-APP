// ignore_for_file: prefer_const_constructors, unnecessary_import, prefer_const_literals_to_create_immutables, unused_import, unused_local_variable, non_constant_identifier_names, duplicate_import

import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/controller/auth_controller.dart';
import 'package:darshannepal/screens/Auth_screen/login_screen.dart';
import 'package:darshannepal/screens/Auth_screen/signup_screen.dart';
import 'package:darshannepal/screens/Home_screen/home_screen1.dart';
import 'package:darshannepal/services/storage.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';

import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final AuthController authController = Get.put(AuthController());

  changeScreen() {
    Future.delayed(const Duration(seconds: 3), () {
      if (Storage().getBool('firstOpen') == null) {
        Get.off(() => const LoginScreen());
      } else {
        Get.off(() => HomeScreen1());
      }
    });
  }

  @override
  void initState() {
    changeScreen();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Stack(
        children: [
          // Base gradient background (soft glass look)
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Color.fromARGB(255, 76, 136, 204), // light cyan
                  Color.fromARGB(255, 209, 191, 152), // slightly deeper tone
                ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),

          // Glassmorphic effect using BackdropFilter
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(
              color: Colors.white.withOpacity(0.1),
            ),
          ),

          // Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // App Logo
                Container(
                  width: screenWidth * 0.6,
                  height: screenHeight * 0.25,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage(icAppLogo),
                      fit: BoxFit.contain,
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                // Beautiful "Nepal Darshan" Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Nepal ',
                      style: GoogleFonts.dancingScript(
                        textStyle: const TextStyle(
                          fontSize: 42,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Container(
                      height: 45,
                      width: 45,
                      decoration: BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage(icAppLogo2),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    Text(
                      'Darshan',
                      style: GoogleFonts.dancingScript(
                        textStyle: const TextStyle(
                          fontSize: 42,
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
