import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'services/localization_service.dart';
import 'widgets/common_button.dart';
import 'controllers/getxControllers/profile_controller.dart';
import 'controllers/getxControllers/location_controller.dart';
import 'controllers/utills/app_colors.dart';

class SelfProfileScreen extends StatelessWidget {
  SelfProfileScreen({super.key});
  final ProfileController controller = Get.put(ProfileController());
  final LocationController locationController = Get.find<LocationController>();

  @override
  Widget build(BuildContext context) {
    final localizationService = LocalizationService.to;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'profile_title'.tr,
          style: const TextStyle(
            color: Color(0xFF1A1A1A),
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(vertical: 24),
              width: double.infinity,
              child: Column(
                children: [
                  // Profile Image
                  const CircleAvatar(
                    radius: 60,
                    backgroundImage: NetworkImage(
                      'https://i.pravatar.cc/300?u=mentisa',
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Name and Badge
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Obx(
                        () => Text(
                          controller.name.value,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),
                      Obx(
                        () => Container(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.8,
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 6,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFD97706),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            locationController.selectedLocation.value.tr
                                .toUpperCase(),
                            style: const TextStyle(
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                              letterSpacing: 0.5,
                            ),
                            textAlign: TextAlign.center,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  Text(
                    'bio'.tr,
                    style: const TextStyle(
                      fontSize: 14,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Age Chips
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildAgeChip('2_5_yrs'.tr),
                      const SizedBox(width: 8),
                      _buildAgeChip('8_12_yrs'.tr),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Stats Row
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStatItem('5', 'meetups_stat'.tr),
                      Container(width: 1, height: 40, color: Colors.grey[200]),
                      _buildStatItem('12', 'connected_stat'.tr),
                      Container(width: 1, height: 40, color: Colors.grey[200]),
                      _buildStatItem('4.8', 'verified_stat'.tr),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // Buttons
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 24),
                    child: Row(
                      children: [
                        Expanded(
                          child: CommonButton(
                            text: 'edit_profile_btn'.tr,
                            onPressed: () => Get.toNamed('/edit-profile'),
                            backgroundColor: const Color(0xFFD68A5E),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: OutlinedButton(
                            onPressed: () {},
                            style: OutlinedButton.styleFrom(
                              foregroundColor: const Color(0xFFD68A5E),
                              side: const BorderSide(color: Color(0xFFD68A5E)),
                              padding: const EdgeInsets.symmetric(vertical: 14),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                'share_profile_btn'.tr,
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            // Sections
            _buildSectionHeader('about_you'.tr),
            _buildInfoList([
              {'label': 'email_label'.tr, 'value': 'sarah.m@example.com'},
              {'label': 'joined_label'.tr, 'value': 'March 2023'},
              {'label': 'last_active_label'.tr, 'value': 'Today, 2:14 PM'},
            ]),

            const SizedBox(height: 24),

            _buildSectionHeader('your_activity'.tr),
            _buildInfoList([
              {
                'label': 'meetups_attended'.tr,
                'value': '24',
                'icon': Icons.calendar_month,
              },
              {
                'label': 'events_organized'.tr,
                'value': '3',
                'icon': Icons.group_outlined,
              },
            ]),

            const SizedBox(height: 24),
            _buildSectionHeader('quick_settings'.tr),
            _buildSettingsItem(
              'push_notifications'.tr,
              controller.pushNotifications,
              (v) => controller.togglePushNotifications(v),
            ),
            const SizedBox(height: 8),
            _buildSettingsItem(
              'discovery_mode'.tr,
              controller.discoveryMode,
              (v) => controller.toggleDiscoveryMode(v),
            ),
            const SizedBox(height: 8),
            _buildLanguageDropdown(localizationService),

            const SizedBox(height: 24),

            // Verification Box
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: const Color(0xFFF0FDF4),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFFDCFCE7)),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.check_circle_outline,
                      color: Color(0xFF16A34A),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        'verified_parent_msg'.tr,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Color(0xFF166534),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 48),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildAgeChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      decoration: BoxDecoration(
        color: const Color(0xFFF3F4F6),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(fontSize: 12, color: Colors.grey),
      ),
    );
  }

  Widget _buildStatItem(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 0, 24, 12),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.grey,
            letterSpacing: 1.2,
          ),
        ),
      ),
    );
  }

  Widget _buildInfoList(List<Map<String, dynamic>> items) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Column(
        children: items.map((item) {
          final isLast = items.last == item;
          return Padding(
            padding: EdgeInsets.only(bottom: isLast ? 0 : 16.0),
            child: Row(
              children: [
                if (item['icon'] != null) ...[
                  Icon(
                    item['icon'] as IconData,
                    size: 18,
                    color: const Color(0xFFD97706),
                  ),
                  const SizedBox(width: 12),
                ],
                Text(
                  item['label'] as String,
                  style: const TextStyle(color: Colors.grey),
                ),
                const Spacer(),
                Text(
                  item['value'] as String,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
              ],
            ),
          );
        }).toList(),
      ),
    );
  }

  Widget _buildSettingsItem(
    String label,
    RxBool value,
    Function(bool) onChanged,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          Obx(
            () => Switch(
              value: value.value,
              onChanged: onChanged,
              activeColor: const Color(0xFFD97706),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLanguageDropdown(LocalizationService localizationService) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 24),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              'language'.tr,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: localizationService.languageCode,
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: Color(0xFF94A3B8),
                size: 20,
              ),
              onChanged: (String? newValue) {
                if (newValue != null) {
                  Locale locale;
                  switch (newValue) {
                    case 'sv':
                      locale = const Locale('sv', 'SE');
                      break;
                    case 'fr':
                      locale = const Locale('fr', 'FR');
                      break;
                    case 'ar':
                      locale = const Locale('ar', 'AE');
                      break;
                    case 'es':
                      locale = const Locale('es', 'ES');
                      break;
                    case 'en':
                    default:
                      locale = const Locale('en', 'US');
                      break;
                  }
                  localizationService.updateLocale(locale);
                }
              },
              items: [
                DropdownMenuItem(
                  value: 'en',
                  child: Text(
                    'english'.tr,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
                DropdownMenuItem(
                  value: 'sv',
                  child: Text(
                    'swedish'.tr,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
                DropdownMenuItem(
                  value: 'fr',
                  child: Text(
                    'french'.tr,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
                DropdownMenuItem(
                  value: 'ar',
                  child: Text(
                    'arabic'.tr,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
                DropdownMenuItem(
                  value: 'es',
                  child: Text(
                    'spanish'.tr,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF475569),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFFD97706),
      unselectedItemColor: Colors.grey,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      currentIndex: 4, // Profile
      onTap: (index) {
        if (index == 0) Get.offAllNamed('/home');
        if (index == 1) Get.toNamed('/find-parents');
        if (index == 2) Get.toNamed('/messages');
        if (index == 3) Get.toNamed('/meetups');
        if (index == 4) Get.offNamed('/profile');
      },
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.home_outlined),
          label: 'home'.tr,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.explore_outlined),
          label: 'discover'.tr,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.chat_bubble_outline),
          label: 'chat'.tr,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.group_outlined),
          label: 'meetups'.tr,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person),
          label: 'profile'.tr,
        ),
      ],
    );
  }
}
