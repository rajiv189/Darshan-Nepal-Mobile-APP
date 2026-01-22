// ignore_for_file: duplicate_import, unused_import

import 'package:darshannepal/consts/colors.dart';
import 'package:darshannepal/controller/auth_controller.dart';
import 'package:darshannepal/controller/settingsController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
// import 'settings_controller.dart';

class SettingsScreen extends StatelessWidget {
  SettingsScreen({super.key});
  final authController = Get.find<AuthController>();

  final SettingsController controller = Get.put(SettingsController());

  void _showLanguageDialog() {
    Get.defaultDialog(
      title: 'Select Language',
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            title: const Text('English'),
            onTap: () {
              Get.back();

              Get.snackbar('Language', 'English selected');
            },
          ),
          ListTile(
            title: const Text('Nepali'),
            onTap: () {
              Get.back();

              Get.snackbar('Language', 'Nepali selected');
            },
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: lightGrey,
      appBar: AppBar(
          backgroundColor: const Color(0xFF0D6EFD),
          title: const Text('Settings')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // ListTile(
            //   leading: const Icon(Icons.person),
            //   title: const Text('Profile'),
            //   subtitle: const Text('Update your profile info'),
            //   onTap: () => Get.toNamed('/profile'), // Your profile route
            // ),
            // const Divider(),
            Obx(() => SwitchListTile(
                  title: const Text('Enable Notifications'),
                  value: controller.notificationsEnabled.value,
                  onChanged: controller.toggleNotifications,
                  secondary: const Icon(Icons.notifications),
                )),
            const Divider(),
            Obx(() => SwitchListTile(
                  title: const Text('Dark Mode'),
                  value: controller.isDarkMode.value,
                  onChanged: controller.toggleDarkMode,
                  secondary: const Icon(Icons.brightness_6),
                )),
            const Divider(),
            ListTile(
              leading: const Icon(Icons.language),
              title: const Text('Language'),
              subtitle: const Text('Select app language'),
              onTap: _showLanguageDialog,
            ),
            const Divider(),
            // ListTile(
            //   leading: const Icon(Icons.logout),
            //   title: const Text('Logout'),
            //   onTap: _confirmLogout,
            // ),

            TextButton.icon(
              onPressed: () => authController.logout(context),
              icon: const Icon(Icons.logout, color: Colors.red),
              label: const Text(
                "Log out",
                style: TextStyle(
                    color: Colors.redAccent, fontWeight: FontWeight.bold),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
