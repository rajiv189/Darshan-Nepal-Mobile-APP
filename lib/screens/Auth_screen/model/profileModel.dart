// To parse this JSON data, do
//
//     final profileModel = profileModelFromJson(jsonString);

// ignore_for_file: unused_import, depend_on_referenced_packages, file_names

import 'package:meta/meta.dart';
import 'dart:convert';

ProfileModel profileModelFromJson(String str) =>
    ProfileModel.fromJson(json.decode(str));

String profileModelToJson(ProfileModel data) => json.encode(data.toJson());

class ProfileModel {
  final String email;
  final int id;
  final String username;
  final String? profileImage; // <-- Add this line

  ProfileModel({
    required this.email,
    required this.id,
    required this.username,
    this.profileImage, // <-- Add this line
  });

  factory ProfileModel.fromJson(Map<String, dynamic> json) => ProfileModel(
        email: json["email"],
        id: json["id"],
        username: json["username"],
        profileImage: json['profile_image'], // <-- Add this line
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "id": id,
        "username": username,
        "profile_image": profileImage,
      };
}
