import 'package:get/get.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';
import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math' as math;
class NearbyMapController extends GetxController {
  var userLocation = const LatLng(59.3293, 18.0686).obs; // Default Stockholm
  var isLoading = true.obs;
  var isSearching = false.obs;
  var isLocating = false.obs;
  var mapZoom = 15.0.obs;
  var searchRadius = 1.0.obs; // In Kilometers
  var selectedAddress = ''.obs;

  GoogleMapController? mapController;
  final TextEditingController searchBoxController = TextEditingController();

  @override
  void onInit() {
    super.onInit();
    _initMap();
  }

  @override
  void onClose() {
    searchBoxController.dispose();
    super.onClose();
  }

  Future<void> _initMap() async {
    bool hasPermission = await _handleLocationPermission();
    if (hasPermission) {
      await _getCurrentLocation();
    }
    isLoading.value = false;
  }

  Future<bool> _handleLocationPermission() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      Get.snackbar('Error', 'Location services are disabled. Please enable them.', snackPosition: SnackPosition.BOTTOM);
      return false;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        Get.snackbar('Error', 'Location permissions are denied', snackPosition: SnackPosition.BOTTOM);
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      Get.snackbar('Error', 'Location permissions are permanently denied, we cannot request permissions.', snackPosition: SnackPosition.BOTTOM);
      return false;
    }

    return true;
  }

  void onMapCreated(GoogleMapController controller) {
    mapController = controller;
    mapController?.animateCamera(CameraUpdate.newLatLngZoom(userLocation.value, mapZoom.value));
  }


  Future<void> _getCurrentLocation() async {
    isLocating.value = true;
    try {
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );
      userLocation.value = LatLng(position.latitude, position.longitude);
      mapController?.animateCamera(CameraUpdate.newLatLngZoom(userLocation.value, mapZoom.value));
      await _updateAddressFromLocation(userLocation.value);
    } catch (e) {
      debugPrint("Error getting location: $e");
    } finally {
      isLocating.value = false;
    }
  }

  Future<void> searchLocation(String query) async {
    if (query.isEmpty) return;

    isSearching.value = true;
    try {
      List<Location> locations = await locationFromAddress(query);
      if (locations.isNotEmpty) {
        final loc = locations.first;
        userLocation.value = LatLng(loc.latitude, loc.longitude);
        mapController?.animateCamera(CameraUpdate.newLatLngZoom(userLocation.value, mapZoom.value));
        selectedAddress.value = query;
        searchBoxController.text = query;
      } else {
        Get.snackbar('Error', 'Location not found', snackPosition: SnackPosition.BOTTOM);
      }
    } catch (e) {
      debugPrint("Search error: $e");
      Get.snackbar('Error', 'Could not find location', snackPosition: SnackPosition.BOTTOM);
    } finally {
      isSearching.value = false;
    }
  }

  void onCameraMove(CameraPosition position) {
    userLocation.value = position.target;
    mapZoom.value = position.zoom;
    
    // Dynamically adjust search radius based on zoom level
    // Simplified scale: roughly 1km at zoom 15, 2km at zoom 14, etc.
    double baseRadius = 1.0; 
    searchRadius.value = baseRadius * math.pow(2, 15 - position.zoom);
    
    // Clamp it to reasonable bounds
    if (searchRadius.value < 0.1) searchRadius.value = 0.1;
    if (searchRadius.value > 50.0) searchRadius.value = 50.0;
  }

  void onCameraIdle() {
    _updateAddressFromLocation(userLocation.value);
  }

  Future<void> _updateAddressFromLocation(LatLng location) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );
      if (placemarks.isNotEmpty) {
        final p = placemarks.first;
        List<String> parts = [];
        
        // Prioritize more descriptive address parts
        if (p.subLocality != null && p.subLocality!.isNotEmpty) {
          parts.add(p.subLocality!);
        }
        if (p.locality != null && p.locality!.isNotEmpty) {
          parts.add(p.locality!);
        } else if (p.subAdministrativeArea != null && p.subAdministrativeArea!.isNotEmpty) {
          parts.add(p.subAdministrativeArea!);
        }
        
        if (p.administrativeArea != null && p.administrativeArea!.isNotEmpty) {
          parts.add(p.administrativeArea!);
        }

        // If no locality info, fallback to street but avoid "Box"
        if (parts.isEmpty && p.street != null && p.street!.isNotEmpty && !p.street!.contains('Box')) {
          parts.add(p.street!);
        }
        
        selectedAddress.value = parts.isNotEmpty 
            ? parts.join(", ") 
            : "${location.latitude.toStringAsFixed(4)}, ${location.longitude.toStringAsFixed(4)}";
        searchBoxController.text = selectedAddress.value;
      }
    } catch (e) {
      debugPrint("Geocoding error: $e");
    }
  }

  void confirmLocation() {
    Get.back(
      result: {
        'location': userLocation.value,
        'address': selectedAddress.value,
      },
    );
  }

  Future<void> refreshLocation() async {
    await _getCurrentLocation();
  }
}
