// ignore_for_file: unused_import, depend_on_referenced_packages, file_names, avoid_print

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:http/http.dart' as http;

class ImageController extends GetxController {
  final Rx<File?> selectedImage = Rx<File?>(null);

  final picker = ImagePicker();

  // Pick image from camera or gallery
  Future<void> pickImage(ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source, imageQuality: 75);
    if (pickedFile != null) {
      selectedImage.value = File(pickedFile.path);
    }
  }

  // Pick and Upload
  Future<void> pickImageAndUpload(String token, ImageSource source) async {
    final pickedFile = await picker.pickImage(source: source, imageQuality: 75);

    if (pickedFile != null) {
      final file = File(pickedFile.path);
      selectedImage.value = file;
      await uploadProfileImage(token, file);
    } else {
      Get.snackbar("Cancelled", "No image selected.");
    }
  }

  // Upload to backend
  Future<void> uploadProfileImage(String token, File imageFile) async {
    var uri = Uri.parse('http://10.0.2.2:8000/profile/profile-image/');

    final request = http.MultipartRequest('PATCH', uri);
    request.headers['Authorization'] = 'Token $token';

    request.files.add(await http.MultipartFile.fromPath(
      'profile_image',
      imageFile.path,
    ));

    final response = await request.send();

    if (response.statusCode == 200 || response.statusCode == 201) {
      Get.snackbar("Success", "Profile image uploaded!");
    } else {
      final res = await http.Response.fromStream(response);
      debugPrint("Error: ${res.body}");
      Get.snackbar("Upload Failed", "Status code: ${response.statusCode}");
    }
  }
}
