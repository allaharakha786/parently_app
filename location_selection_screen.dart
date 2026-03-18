import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_places_flutter/google_places_flutter.dart';
import 'package:parently_app/controllers/getxControllers/auth_controller.dart';
import 'controllers/utills/app_colors.dart';
import 'controllers/getxControllers/location_controller.dart';
import 'widgets/common_button.dart';
import 'widgets/section_header.dart';
import 'package:geolocator/geolocator.dart';

class LocationSelectionScreen extends StatelessWidget {
  LocationSelectionScreen({super.key});
  final TextEditingController locationController = TextEditingController();
  final AuthContollers authController = Get.find<AuthContollers>();

  @override
  Widget build(BuildContext context) {
    const kGoogleApiKey = "AIzaSyBNBdy-t5Bo8Zl1ca0rY3vBl5wm6Tyzxj4";

    final controller = Get.find<LocationController>();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: AppColors.backgroundColor,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionHeader(
              title: "where_do_you_live".tr,
              subtitle: "choose_neighborhood".tr,
            ),
            const SizedBox(height: 32),

            _buildCurrentLocationButton(controller),
            const SizedBox(height: 16),

            // Expanded(
            //   child: ListView.separated(
            //     itemCount: controller.locations.length,
            //     separatorBuilder: (context, index) =>
            //         const SizedBox(height: 12),
            //     itemBuilder: (context, index) {
            //       final location = controller.locations[index];
            //       // Wrap the individual item in Obx to avoid the lazy builder error
            //       return Obx(() {
            //         final isSelected =
            //             controller.selectedLocation.value == location['title'];
            //         return _buildLocationItem(location, isSelected, controller);
            //       });
            //     },
            //   ),
            // ),
            GooglePlaceAutoCompleteTextField(
              textEditingController: locationController,
              googleAPIKey: kGoogleApiKey,
              inputDecoration: InputDecoration(
                hintText: "search_area".tr,
                hintStyle: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
                prefixIcon: const Icon(
                  Icons.search,
                  color: AppColors.textSecondary,
                ),
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 16,
                ),
              ),
              boxDecoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderColor),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.03),
                    blurRadius: 10,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              debounceTime: 800,
              isLatLngRequired: true,
              getPlaceDetailWithLatLng: (prediction) {
                print(prediction.lat);
                print(prediction.lng);
              },
              itemClick: (prediction) {
                locationController.text = prediction.description!;
                controller.selectLocation(prediction.description!);
              },
              itemBuilder: (context, index, prediction) {
                return Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 14,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    border: Border(
                      bottom: BorderSide(
                        color: AppColors.borderColor.withOpacity(0.5),
                        width: 1,
                      ),
                    ),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: BoxDecoration(
                          color: AppColors.primary.withOpacity(0.1),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.location_on_rounded,
                          color: AppColors.primary,
                          size: 20,
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Text(
                          prediction.description ?? '',
                          style: const TextStyle(
                            fontSize: 14,
                            color: AppColors.textPrimary,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                );
              },
              seperatedBuilder: const SizedBox.shrink(),
            ),
            const SizedBox(height: 16),

            Obx(
              () => CommonButton(
                text: 'continue_btn'.tr,
                isLoading: authController.userUpdateProfileLoading.value,
                onPressed: () async {
                  if (controller.selectedLocation.value.isEmpty) {
                    Get.snackbar(
                      'select_location'.tr,
                      'please_select_location'.tr,
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.red.withOpacity(0.1),
                    );
                    return;
                  }

                  bool success =
                      await authController.updateUserProfileController(
                    address: controller.selectedLocation.value,
                  );

                  if (success) {
                    final args = Get.arguments;
                    if (args != null &&
                        args is Map &&
                        args['fromSetup'] == true) {
                      Get.offAllNamed('/home');
                    } else if (Get.previousRoute.isNotEmpty &&
                        Get.previousRoute != '/setup' &&
                        Get.previousRoute != '/login' &&
                        Get.previousRoute != '/') {
                      Get.back();
                    } else {
                      Get.offAllNamed('/home');
                    }
                  }
                },
              ),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentLocationButton(LocationController controller) {
    return Obx(() {
      final hasNearby = controller.detectedNearbyLocations.isNotEmpty;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () async {
              LocationPermission permission =
                  await Geolocator.checkPermission();
              if (permission == LocationPermission.denied) {
                permission = await Geolocator.requestPermission();
              }

              if (permission == LocationPermission.always ||
                  permission == LocationPermission.whileInUse) {
                final result = await Get.toNamed('/map');
                if (result != null && result is Map) {
                  final String address = result['address'];
                  if (address.isNotEmpty) {
                    if (!controller.detectedNearbyLocations.contains(address)) {
                      controller.detectedNearbyLocations.insert(0, address);
                    }
                    controller.selectLocation(address);
                  }
                }
              } else if (permission == LocationPermission.deniedForever) {
                Get.snackbar(
                  'Permission Required',
                  'Location permissions are permanently denied. Please enable them in settings.',
                  snackPosition: SnackPosition.BOTTOM,
                );
              }
            },
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.locationIconBg,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFC1DED3)),
              ),
              child: Row(
                children: [
                  if (controller.isLoading.value)
                    const SizedBox(
                      width: 24,
                      height: 24,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        valueColor: AlwaysStoppedAnimation<Color>(
                          AppColors.locationIcon,
                        ),
                      ),
                    )
                  else
                    const Icon(
                      Icons.my_location,
                      color: AppColors.locationIcon,
                    ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'use_current_area'.tr,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.textPrimary,
                          ),
                        ),
                        Text(
                          controller.isLoading.value
                              ? 'detecting'.tr
                              : 'auto_detected'.tr,
                          style: const TextStyle(
                            fontSize: 12,
                            color: AppColors.textSecondary,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (!controller.isLoading.value)
                    const Icon(
                      Icons.arrow_forward,
                      color: AppColors.locationIcon,
                    ),
                ],
              ),
            ),
          ),
          if (hasNearby) ...[
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'nearby_areas'.tr,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Text(
                    '1 km away',
                    style: TextStyle(
                      fontSize: 10,
                      color: AppColors.primary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.zero,
                itemCount: controller.detectedNearbyLocations.length,
                itemBuilder: (context, index) {
                  final area = controller.detectedNearbyLocations[index];
                  final isSelected = controller.selectedLocation.value == area;
                  return Padding(
                    padding: const EdgeInsets.only(right: 8.0),
                    child: ChoiceChip(
                      label: Text(area),
                      selected: isSelected,
                      onSelected: (selected) {
                        if (selected) controller.selectLocation(area);
                      },
                      selectedColor: AppColors.primary.withOpacity(0.2),
                      backgroundColor: Colors.white,
                      labelStyle: TextStyle(
                        color: isSelected
                            ? AppColors.primary
                            : AppColors.textPrimary,
                        fontWeight: isSelected
                            ? FontWeight.bold
                            : FontWeight.normal,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                        side: BorderSide(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.borderColor,
                          width: isSelected ? 1.5 : 1,
                        ),
                      ),
                      showCheckmark: false,
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 16),
            const Divider(),
          ],
        ],
      );
    });
  }
}
