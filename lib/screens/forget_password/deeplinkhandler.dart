// ignore_for_file: depend_on_referenced_packages, use_build_context_synchronously, unused_import, avoid_print, prefer_const_constructors

// import 'dart:async';
// import 'package:darshannepal/screens/forget_password/resetpassword.dart';
// import 'package:flutter/material.dart';
// import 'package:uni_links/uni_links.dart';

//import 'package:uni_links3/uni_links.dart'; // Make sure to use `uni_links3`
//import 'reset_password_screen.dart'; // Adjust import path

// class DeepLinkHandler extends StatefulWidget {
//   final Widget child;

//   const DeepLinkHandler({super.key, required this.child});

//   @override
//   State<DeepLinkHandler> createState() => _DeepLinkHandlerState();
// }

// class _DeepLinkHandlerState extends State<DeepLinkHandler> {
//   StreamSubscription? _sub;

//   @override
//   void initState() {
//     super.initState();
//     _initDeepLinkListener();
//   }

//   void _initDeepLinkListener() {
//     _sub = linkStream.listen(
//         (Uri? uri) {
//           if (uri != null &&
//               uri.scheme == 'darshannepal' &&
//               uri.host == 'reset-password') {
//             final uid = uri.queryParameters['uid'];
//             final token = uri.queryParameters['token'];
//             if (uid != null && token != null) {
//               Navigator.of(context).push(
//                 MaterialPageRoute(
//                   builder: (_) => ManualResetPasswordScreen(),
//                 ),
//               );
//             }
//           }
//         } as void Function(String? event)?, onError: (err) {
//       print("Deep link error: $err");
//     });
//   }

//   @override
//   void dispose() {
//     _sub?.cancel();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return widget.child;
//   }
// }
