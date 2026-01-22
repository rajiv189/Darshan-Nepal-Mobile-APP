// ignore_for_file: unnecessary_import, unused_import, duplicate_import, prefer_const_constructors, avoid_print, use_build_context_synchronously, unused_element, unnecessary_cast, recursive_getters, unused_local_variable

import 'dart:ffi';
import 'dart:io';

import 'package:darshannepal/consts/consts.dart';
import 'package:darshannepal/screens/Auth_screen/login_screen.dart';
import 'package:darshannepal/screens/Auth_screen/model/auth_token_model.dart';
import 'package:darshannepal/screens/Auth_screen/model/login_model.dart';
import 'package:darshannepal/screens/Auth_screen/model/profileModel.dart';
import 'package:darshannepal/screens/Home_screen/home_screen1.dart';
import 'package:darshannepal/services/auth_services.dart';
import 'package:darshannepal/services/storage.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';

//import '../models/token_model.dart';
import '../services/storage.dart'; // assuming you have a storage() function here

import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:flutter_dotenv/flutter_dotenv.dart';
// import '../models/login_model.dart';
// import '../models/registration_model.dart';
// import '../models/profile_model.dart';
// import '../screens/home_screen.dart';
// import '../screens/login_screen.dart';
// import '../services/storage.dart';

class AuthController extends GetxController {
  var isLoading = false.obs;

  void setLoading(bool value) => isLoading.value = value;
  void setRloading() => isLoading.value = false;

  /// LOGIN FUNCTION
  void loginFunc(String data, BuildContext ctx) async {
    setLoading(true);
    try {
      var url = Uri.parse('${dotenv.env['API_BASE_URL']}/auth/token/login/');
      var response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: data,
      );

      print("\u{1F501} Server response: ${response.body}");

      if (response.statusCode == 200) {
        String accessToken = accessTokenModelFromJson(response.body).authToken;
        Storage().setString('accessToken', accessToken);
        print("\u{2705} Token saved: $accessToken");

        // Fetch user info
        final userUrl =
            Uri.parse('${dotenv.env['API_BASE_URL']}/auth/users/me/');
        final userResponse = await http.get(
          userUrl,
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Token $accessToken',
          },
        );

        if (userResponse.statusCode == 200) {
          Storage().setString('userData', userResponse.body);
          print(
              "\u{1F4E6} Saved user data: ${Storage().getString('userData')}");
          setLoading(false);
          Get.to(() => HomeScreen1());
        } else {
          setLoading(false);
          print("\u{274C} Failed to fetch user data: ${userResponse.body}");
        }
      } else {
        setLoading(false);
        print("HTTP POST ERROR: ${response.statusCode}");
        print("\u{274C} Error body: ${response.body}");
      }
    } catch (e) {
      setLoading(false);
      print("Exception during login: $e");
    }
  }

  /// REGISTRATION FUNCTION
  void registerFunc(String data, BuildContext ctx) async {
    setLoading(true);
    try {
      var url = Uri.parse('${dotenv.env['API_BASE_URL']}/auth/users/');
      var response = await http.post(
        url,
        headers: {
          'Content-Type': 'application/json',
        },
        body: data,
      );

      if (response.statusCode == 201) {
        setLoading(false);

        // Optional: clear previous session data
        Storage().removeKey('userData');
        Storage().removeKey('accessToken');

        print("\u{2705} Registration successful");
        Get.to(() => LoginScreen());
      } else if (response.statusCode == 400) {
        setRloading();
        var errorData = jsonDecode(response.body);
        showErrorPopup(
          ctx,
          errorData['password']?[0] ?? 'Password issue',
          errorData['username']?[0] ?? 'Username issue',
          errorData['email']?[0] ?? 'Email issue',
        );
        print("Registration error response: $errorData");
      }
    } catch (e) {
      setLoading(false);
      print("Exception during registration: $e");
    }
  }

  /// LOGOUT FUNCTION
  void logout(BuildContext context) async {
    try {
      final accessToken = Storage().getString('accessToken');
      if (accessToken != null) {
        final url =
            Uri.parse('${dotenv.env['API_BASE_URL']}/auth/token/logout/');
        final response = await http.post(
          url,
          headers: {
            'Authorization': 'Token $accessToken',
            'Content-Type': 'application/json',
          },
        );
        print("\u{1F513} Logout response: ${response.statusCode}");
      }

      Storage().removeKey('accessToken');
      Storage().removeKey('userData');

      print("\u{1F9F9} Cleared accessToken and userData");
      Get.offAll(() => LoginScreen());
    } catch (e) {
      print("\u{274C} Error during logout: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout failed. Please try again.')),
      );
    }
  }

  /// GET USER FUNCTION
  void getuserFunc(String data, BuildContext ctx) async {
    setLoading(true);
    try {
      final accessToken = Storage().getString('accessToken');
      if (accessToken == null) {
        showErrorPopup(ctx, 'Error to get data', '', '');
        return;
      }

      final url = Uri.parse('${dotenv.env['API_BASE_URL']}/auth/users/me/');
      final response = await http.get(
        url,
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Token $accessToken',
        },
      );

      if (response.statusCode == 200) {
        Storage().setString('userData', response.body);
        Get.to(() => HomeScreen1());
      } else {
        setLoading(false);
        print("Error fetching user: ${response.statusCode} - ${response.body}");
      }
    } catch (e) {
      setLoading(false);
      showErrorPopup(ctx, 'Error to get data', '', '');
    }
  }

  /// GET USER DATA FROM STORAGE
  ProfileModel? getUserData() {
    String? jsonData = Storage().getString('userData');
    if (jsonData != null) {
      return profileModelFromJson(jsonData);
    }
    return null;
  }

  /// UPLOAD PROFILE IMAGE
  Future<void> uploadProfileImage(File imageFile, BuildContext context) async {
    try {
      final accessToken = Storage().getString('accessToken');
      if (accessToken == null) return;

      final url =
          Uri.parse('${dotenv.env['API_BASE_URL']}/auth/profile-image/');
      final request = http.MultipartRequest('PATCH', url);
      request.headers['Authorization'] = 'Token $accessToken';
      request.files.add(
          await http.MultipartFile.fromPath('profile_image', imageFile.path));

      final response = await request.send();

      if (response.statusCode == 200) {
        Get.snackbar('Success', 'Profile image updated');
        getuserFunc('', context);
      } else {
        Get.snackbar('Error', 'Failed to update profile image');
      }
    } catch (e) {
      Get.snackbar('Exception', 'Something went wrong: $e');
    }
  }
}

void showErrorPopup(BuildContext context, String passwordError,
    String usernameError, String emailError) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('Registration Error'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (passwordError.isNotEmpty)
            Text('\u{1F510} Password: $passwordError'),
          if (usernameError.isNotEmpty)
            Text('\u{1F464} Username: $usernameError'),
          if (emailError.isNotEmpty) Text('\u{1F4E7} Email: $emailError'),
        ],
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(ctx).pop(),
          child: const Text('OK'),
        ),
      ],
    ),
  );
}
