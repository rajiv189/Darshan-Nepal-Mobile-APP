// ignore_for_file: prefer_const_constructors, unnecessary_import, unused_import, deprecated_member_use, await_only_futures

import 'package:darshannepal/common_widget/exit_dialogue.dart';
import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/consts/images.dart';
import 'package:darshannepal/consts/strings.dart';
import 'package:darshannepal/consts/styles.dart';
import 'package:darshannepal/controller/auth_controller.dart';
import 'package:darshannepal/controller/home_controller.dart';
import 'package:darshannepal/screens/Home_screen/home_screen2.dart';
import 'package:darshannepal/screens/Plan%20screen/planscreen.dart';
import 'package:darshannepal/screens/explore_screen/explore_screen.dart';
import 'package:darshannepal/screens/map_screen/mapScreen2.dart';
import 'package:darshannepal/screens/map_screen/map_screen.dart';
import 'package:darshannepal/screens/profile_screen/profile_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class HomeScreen1 extends StatelessWidget {
  HomeScreen1({super.key});
  final authController = Get.put(AuthController());
  @override
  Widget build(BuildContext context) {
    var controller = Get.put(HomeController());

    var navbarItem = [
      BottomNavigationBarItem(
          icon: Icon(Icons.home, weight: 26), label: 'Home'),
      BottomNavigationBarItem(
          icon: Icon(Icons.explore, weight: 26), label: 'Explore'),
      BottomNavigationBarItem(icon: Icon(Icons.map, weight: 26), label: 'Map'),
      BottomNavigationBarItem(
          icon: Icon(Icons.flight_takeoff, weight: 26), label: 'Plan'),
      BottomNavigationBarItem(
          icon: Icon(Icons.person, weight: 26), label: 'Account'),
    ];

    var navbody = [
      HomeScreen2(),
      ExploreScreen(),
      MapScreen2(),
      PlanScreen(),
      ProfileScreen(),
    ];

    return WillPopScope(
      onWillPop: () async {
        // Await dialog and return user choice
        final shouldExit = await exitDialogue(context);
        return shouldExit;
      },

      // return WillPopScope(
      //   onWillPop: () async {
      //     if (controller.currentNavIndex.value == 0) {
      //       // ✅ Show exit confirmation dialog and return user's choice
      //       final shouldExit = await showDialog<bool>(
      //         context: context,
      //         barrierDismissible: false,
      //         builder: (context) => exitDialogue(context),
      //       );

      //       // ✅ If user pressed "Yes", exit the app
      //       if (shouldExit == true) {
      //         SystemNavigator.pop();
      //       }

      //       return false; // Don't let default back navigation happen
      //     } else {
      //       controller.currentNavIndex.value = 0;
      //       return false;
      //     }
      //   },
      child: Scaffold(
        body: Column(
          children: [
            Obx(() => Expanded(
                child: navbody.elementAt(controller.currentNavIndex.value)))
          ],
        ),
        bottomNavigationBar: Obx(
          () => BottomNavigationBar(
            currentIndex: controller.currentNavIndex.value,
            selectedItemColor: redColor,
            selectedLabelStyle: TextStyle(fontFamily: semibold),
            type: BottomNavigationBarType.fixed,
            backgroundColor: whiteColor,
            items: navbarItem,
            onTap: (value) {
              controller.currentNavIndex.value = value;
            },
          ),
        ),
      ),
    );
  }
}
