// ignore_for_file: use_key_in_widget_constructors, prefer_const_constructors, unnecessary_import, prefer_typing_uninitialized_variables, unused_import, library_private_types_in_public_api, unused_field

import 'dart:async';

import 'package:darshannepal/consts/consts.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Completer<GoogleMapController> _controller = Completer();

  static const CameraPosition _initialposition =
      CameraPosition(target: LatLng(27.7172, 85.3240), zoom: 14);
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xFF0D6EFD),
        title: Text(
          'M A P',
          style: TextStyle(
            fontFamily: bold,
          ),
        ),
      ),
      body: SafeArea(
          child: GoogleMap(
        initialCameraPosition: _initialposition,
        onMapCreated: (GoogleMapController controller) {
          _controller.complete(controller);
        },
      )),
    );
  }
}
