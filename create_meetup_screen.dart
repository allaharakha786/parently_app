import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/utills/app_colors.dart';
import 'widgets/common_button.dart';
import 'widgets/common_input_field.dart';
import 'controllers/getxControllers/create_meetup_controller.dart';
import 'controllers/getxControllers/location_controller.dart';

class CreateMeetupScreen extends StatelessWidget {
  const CreateMeetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(CreateMeetupController());
    final locationController = Get.find<LocationController>();

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: AppColors.backgroundColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'create_meetup_title'.tr,
              style: const TextStyle(
                fontSize: 28,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'create_meetup_subtitle'.tr,
              style: const TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 32),

            _buildLabel('meetup_title_label'.tr),
            CommonInputField(label: '', hintText: 'meetup_playground'.tr),
            const SizedBox(height: 20),

            _buildLabel('meetup_desc_label'.tr),
            TextField(
              maxLines: 4,
              decoration: InputDecoration(
                hintText: 'meetup_desc_hint'.tr,
                hintStyle: const TextStyle(
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
                fillColor: AppColors.fieldFill,
                filled: true,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderColor),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(color: AppColors.borderColor),
                ),
                contentPadding: const EdgeInsets.all(16),
              ),
            ),
            const Align(
              alignment: Alignment.centerRight,
              child: Padding(
                padding: EdgeInsets.only(top: 4.0),
                child: Text(
                  '82/500',
                  style: TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 20),

            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('date_label'.tr),
                      Obx(
                        () => _buildPickerField(
                          controller.dateText,
                          Icons.calendar_today_outlined,
                          onTap: () => controller.pickDate(context),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildLabel('time_label'.tr),
                      Obx(
                        () => _buildPickerField(
                          controller.timeText,
                          Icons.access_time,
                          onTap: () => controller.pickTime(context),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),

            _buildLabel('location_label'.tr),
            Obx(
              () => _buildPickerField(
                locationController.selectedLocation.value.tr,
                Icons.location_on_outlined,
                isLocation: true,
                onTap: () => Get.toNamed('/location'),
              ),
            ),
            const SizedBox(height: 20),

            _buildLabel('max_attendees_label'.tr),
            Row(
              children: [
                const SizedBox(
                  width: 80,
                  child: CommonInputField(label: '', hintText: '10'),
                ),
                const SizedBox(width: 12),
                Text(
                  'including_yourself'.tr,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(height: 24),

            _buildLabel('type_label'.tr),
            Obx(
              () => Row(
                children: [
                  _buildTypeChip(
                    'type_indoor'.tr,
                    controller.selectedType.value == 'type_indoor',
                    () => controller.selectType('type_indoor'),
                  ),
                  const SizedBox(width: 8),
                  _buildTypeChip(
                    'type_outdoor'.tr,
                    controller.selectedType.value == 'type_outdoor',
                    () => controller.selectType('type_outdoor'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            _buildInfoBox(),
            const SizedBox(height: 32),

            CommonButton(
              text: 'create_meetup_btn'.tr,
              onPressed: () {
                Get.snackbar(
                  'Success',
                  'Meetup created successfully!',
                  snackPosition: SnackPosition.BOTTOM,
                  backgroundColor: AppColors.accentOrange,
                  colorText: Colors.white,
                );
                Future.delayed(const Duration(seconds: 1), () => Get.back());
              },
              backgroundColor: AppColors.accentOrange,
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(
        text,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.grey,
        ),
      ),
    );
  }

  Widget _buildPickerField(
    String text,
    IconData icon, {
    bool isLocation = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.borderColor),
        ),
        child: Row(
          children: [
            if (isLocation)
              Icon(icon, color: AppColors.primary, size: 20)
            else
              const SizedBox(),
            if (isLocation) const SizedBox(width: 8) else const SizedBox(),
            Expanded(
              child: Text(
                text,
                style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A1A)),
              ),
            ),
            if (!isLocation) Icon(icon, color: Colors.grey, size: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildTypeChip(String label, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColors.accentOrange : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? AppColors.accentOrange : AppColors.borderColor,
          ),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: isSelected ? Colors.white : Colors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFDCFCE7)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(Icons.lock_outline, color: Color(0xFF16A34A), size: 18),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'meetup_privacy_info'.tr,
              style: const TextStyle(fontSize: 11, color: Color(0xFF166534)),
            ),
          ),
        ],
      ),
    );
  }
}
