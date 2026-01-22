// ignore_for_file: prefer_const_constructors, unused_import, duplicate_import, avoid_print, unnecessary_import

import 'package:darshannepal/consts/styles.dart';
import 'package:darshannepal/controller/settingsController.dart';
import 'package:darshannepal/screens/forget_password/deeplinkhandler.dart';
import 'package:darshannepal/screens/language_translation/app_translations.dart';
import 'package:darshannepal/screens/splash_screen/splash_screen.dart';
import 'package:darshannepal/utils/environment.dart';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:get_storage/get_storage.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get_storage/get_storage.dart';

import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  runZonedGuarded(() async {
    await dotenv.load(fileName: Environment.fileName);
    await GetStorage.init();
    runApp(const MyApp());
  }, (error, stackTrace) {
    print('Caught error in main: $error\n$stackTrace');
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final settingsController = Get.put(SettingsController());

    return Obx(
      () => GetMaterialApp(
        debugShowCheckedModeBanner: false,
        translations: AppTranslations(),
        locale: const Locale('en', 'US'),
        fallbackLocale: const Locale('en', 'US'),
        theme: ThemeData.light().copyWith(
          scaffoldBackgroundColor: Colors.transparent,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.transparent,
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: Colors.white,
            selectedItemColor: Colors.blue,
            unselectedItemColor: Colors.grey,
          ),
        ),
        darkTheme: ThemeData.dark().copyWith(
          scaffoldBackgroundColor: Colors.black,
          appBarTheme: const AppBarTheme(
            backgroundColor: Colors.black,
          ),
          bottomNavigationBarTheme: const BottomNavigationBarThemeData(
            backgroundColor: Color(0xFF121212),
            selectedItemColor: Colors.orangeAccent,
            unselectedItemColor: Colors.white70,
          ),
        ),
        themeMode: settingsController.isDarkMode.value
            ? ThemeMode.dark
            : ThemeMode.light,
        home: const SplashScreen(),
      ),
    );
  }
}







// import 'dart:async';
// import 'package:flutter/material.dart';
// import 'package:flutter_dotenv/flutter_dotenv.dart';
// import 'package:get/get.dart';
// import 'package:get_storage/get_storage.dart';

// // import 'controller/settings_controller.dart';
// // import 'screens/splash_screen.dart';
// // import 'translations.dart';
// // import 'utils/constants.dart';
// // import 'widgets/deep_link_handler.dart';

// Future<void> main() async {
//   WidgetsFlutterBinding.ensureInitialized();

//   runZonedGuarded(() async {
//     await dotenv.load(fileName: Environment.fileName);
//     await GetStorage.init();
//     runApp(const MyApp());
//   }, (error, stackTrace) {
//     print('Caught error in main: $error\n$stackTrace');
//   });
// }

// class MyApp extends StatelessWidget {
//   const MyApp({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final settingsController = Get.put(SettingsController());

//     return Obx(() => DeepLinkHandler(
//           child: GetMaterialApp(
//             debugShowCheckedModeBanner: false,
//             translations: AppTranslations(),
//             locale: const Locale('en', 'US'),
//             fallbackLocale: const Locale('en', 'US'),

//             // 🌞 Light Theme
//             theme: ThemeData.light().copyWith(
//               scaffoldBackgroundColor: Colors.white,
//               appBarTheme: const AppBarTheme(
//                 backgroundColor: Colors.white,
//                 foregroundColor: Colors.black,
//                 elevation: 0,
//               ),
//               bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//                 backgroundColor: Colors.white,
//                 selectedItemColor: Colors.blue,
//                 unselectedItemColor: Colors.grey,
//                 showSelectedLabels: true,
//                 showUnselectedLabels: true,
//               ),
//             ),

//             // 🌙 Dark Theme
//             darkTheme: ThemeData.dark().copyWith(
//               scaffoldBackgroundColor: const Color(0xFF121212),
//               appBarTheme: const AppBarTheme(
//                 backgroundColor: Color(0xFF121212),
//                 foregroundColor: Colors.white,
//                 elevation: 0,
//               ),
//               bottomNavigationBarTheme: const BottomNavigationBarThemeData(
//                 backgroundColor: Color(0xFF121212),
//                 selectedItemColor: Colors.orangeAccent,
//                 unselectedItemColor: Colors.white70,
//                 showSelectedLabels: true,
//                 showUnselectedLabels: true,
//               ),
//             ),

//             themeMode: settingsController.isDarkMode.value
//                 ? ThemeMode.dark
//                 : ThemeMode.light,

//             home: const SplashScreen(),
//           ),
//         ));
//   }
// }
