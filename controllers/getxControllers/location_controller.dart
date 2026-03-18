import 'package:get/get.dart';
import 'package:geolocator/geolocator.dart';
import 'package:geocoding/geocoding.dart';

class LocationController extends GetxController {
  final selectedLocation = "".obs;
  final detectedNearbyLocations = <String>[].obs;
  final isLoading = false.obs;

  final List<Map<String, String>> locations = [
    {'title': 'loc_downtown', 'subtitle': 'loc_downtown_sub'},
    {'title': 'loc_north_bay', 'subtitle': 'loc_north_bay_sub'},
    {'title': 'loc_suburbs_east', 'subtitle': 'loc_suburbs_east_sub'},
    {'title': 'loc_waterfront', 'subtitle': 'loc_waterfront_sub'},
    {'title': 'loc_west_hills', 'subtitle': 'loc_west_hills_sub'},
    {'title': 'loc_south_park', 'subtitle': 'loc_south_park_sub'},
  ];

  void selectLocation(String location) {
    selectedLocation.value = location;
  }

  Future<void> autoDetectLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    isLoading.value = true;
    detectedNearbyLocations.clear();

    // Test if location services are enabled.
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      isLoading.value = false;
      Get.snackbar(
        "Error",
        "Location services are disabled.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        isLoading.value = false;
        Get.snackbar(
          "Permission Denied",
          "Location permission denied.",
          snackPosition: SnackPosition.BOTTOM,
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      isLoading.value = false;
      Get.snackbar(
        "Permission Error",
        "Location permissions are permanently denied. Please enable them in settings.",
        snackPosition: SnackPosition.BOTTOM,
      );
      return;
    }

    // Get current position
    try {
      Position position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
        ),
      );

      // Reverse geocode to get the area/district
      List<Placemark> placemarks = await placemarkFromCoordinates(
        position.latitude,
        position.longitude,
      );

      if (placemarks.isNotEmpty) {
        Set<String> uniqueAreas = {};
        for (var place in placemarks) {
          if (place.subLocality != null && place.subLocality!.isNotEmpty) {
            uniqueAreas.add(place.subLocality!);
          }
          if (place.locality != null && place.locality!.isNotEmpty) {
            uniqueAreas.add(place.locality!);
          }
          if (place.name != null &&
              place.name!.isNotEmpty &&
              place.name != place.subLocality &&
              place.name != place.locality) {
            uniqueAreas.add(place.name!);
          }
        }

        // If we only have 1 or 2 areas, add some simulated nearby ones based on the first area name for demo purposes
        // "Downtown" -> "Downtown (Central)", "Downtown (North)", "Downtown (South)"
        if (uniqueAreas.length < 3) {
          String primary = uniqueAreas.first;
          uniqueAreas.add("$primary (Central)");
          uniqueAreas.add("$primary East");
          uniqueAreas.add("$primary West");
        }

        detectedNearbyLocations.assignAll(uniqueAreas.toList());

        // Don't auto-select yet, let the user choose
        // Wait, if it's the first time they click, maybe highlight the first one?
        // Let's keep it as the user requested: "I want more option area... that I can choose between"
      }
    } catch (e) {
      Get.snackbar(
        "Error",
        "Failed to detect location: $e",
        snackPosition: SnackPosition.BOTTOM,
      );
    } finally {
      isLoading.value = false;
    }
  }
}
