// ignore_for_file: avoid_print, duplicate_import, prefer_const_declarations

import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class ExploreController extends GetxController {
  var places = <Map<String, dynamic>>[].obs;

  var featuredPlaces = [].obs;
  var popularPlaces = [].obs;
  var hiddenPlaces = [].obs;
  var festivalPlaces = [].obs;
  var culturalPlaces = [].obs;
  var famousNamePlaces = [].obs;
  var worldPopularPlaces = [].obs;
  var heritagePlaces = [].obs;
  var lakePlaces = [].obs;
  var parkPlaces = [].obs;
  var foodPlaces = [].obs;
  var futurePlaces = [].obs;
  var popular = [].obs;
  var all = [].obs;
  var famous = [].obs;
  var recommended = [].obs;

  // Main fetch function called from initState
  Future<void> fetchPlaces() async {
    await fetchByTag('featured', featuredPlaces);
    await fetchByTag('popular with locals', popularPlaces);
    await fetchByTag('hidden gems', hiddenPlaces);
    await fetchByTag('festivals', festivalPlaces);
    await fetchByTag('cultural', culturalPlaces);
    await fetchByTag('famous with name', famousNamePlaces);
    await fetchByTag('popular in world', worldPopularPlaces);
    await fetchByTag('world heritage site', heritagePlaces);
    await fetchByTag('popular lake', lakePlaces);
    await fetchByTag('national parks', parkPlaces);
    await fetchByTag('famous food', foodPlaces);
    await fetchByTag('future construction', futurePlaces);

    // Optional: general lists for filtering sections
    await fetchByTag('All', all);
    await fetchByTag('Popular', popular);
    await fetchByTag('Famous', famous);
    await fetchByTag('Recommended', recommended);
  }

  // Tag-based fetch helper
  Future<void> fetchByTag(String tag, RxList list) async {
    try {
      final encodedTag = Uri.encodeComponent(tag); // handles spaces and symbols
      final url = 'http://10.0.2.2:8000/api/places/?tag=$encodedTag';
      final response = await http.get(Uri.parse(url));

      //print("Fetching tag: $tag");
      print("Status Code: ${response.statusCode}");
      // print("Response Body: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        list.value = data;
      } else {
        print('Failed to load data for tag: $tag');
      }
    } catch (e) {
      print('Error fetching tag "$tag": $e');
    }
  }

  Future<void> fetchAllPlacesForSearch() async {
    try {
      final url = 'http://10.0.2.2:8000/api/places/';
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final data = List<Map<String, dynamic>>.from(jsonDecode(response.body));
        places.value = data;
      } else {
        print('❌ Failed to load all places for search');
      }
    } catch (e) {
      print('❌ Error fetching all places: $e');
    }
  }
}
