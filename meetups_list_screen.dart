import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/utills/app_colors.dart';
import 'controllers/getxControllers/meetup_controller.dart';

class MeetupsListScreen extends StatelessWidget {
  const MeetupsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(MeetupController());

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          'meetup_tab_title'.tr,
          style: const TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
        elevation: 0,
        backgroundColor: AppColors.backgroundColor,
        actions: [
          TextButton(
            onPressed: () => Get.toNamed('/create-meetup'),
            child: Text(
              'create_plus'.tr,
              style: const TextStyle(
                color: Color(0xFFD97706),
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          _buildTabs(controller),
          const SizedBox(height: 16),
          Expanded(
            child: Obx(
              () => ListView(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                children: [
                  _buildMeetupItem(
                    0,
                    Icons.park,
                    'meetup_playground'.tr,
                    'date_mar_15'.tr,
                    'loc_central_park'.tr,
                    'parents_going_5'.tr,
                    const Color(0xFFF0FDF4),
                    const Color(0xFF0D9488),
                    controller.selectedMeetupIndex.value == 0,
                    controller,
                  ),
                  const SizedBox(height: 16),
                  _buildMeetupItem(
                    1,
                    Icons.coffee,
                    'meetup_coffee_chat'.tr,
                    'date_mar_18'.tr,
                    'loc_blue_bottle'.tr,
                    'parents_going_3'.tr,
                    const Color(0xFFFFF7ED),
                    const Color(0xFFD97706),
                    controller.selectedMeetupIndex.value == 1,
                    controller,
                  ),
                  const SizedBox(height: 16),
                  _buildMeetupItem(
                    2,
                    Icons.directions_walk,
                    'meetup_stroller'.tr,
                    'date_mar_20'.tr,
                    'loc_river_path'.tr,
                    'parents_going_8'.tr,
                    const Color(0xFFF0FDF4),
                    const Color(0xFF0D9488),
                    controller.selectedMeetupIndex.value == 2,
                    controller,
                  ),
                  const SizedBox(height: 16),
                  _buildMeetupItem(
                    3,
                    Icons.favorite_border,
                    'meetup_support'.tr,
                    'date_mar_22'.tr,
                    'loc_community_center'.tr,
                    'parents_going_12'.tr,
                    const Color(0xFFFEF2F2),
                    const Color(0xFFEF4444),
                    controller.selectedMeetupIndex.value == 3,
                    controller,
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildTabs(MeetupController controller) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Obx(
        () => Row(
          children: [
            _buildTab('tab_upcoming', controller),
            const SizedBox(width: 8),
            _buildTab('tab_attending', controller),
            const SizedBox(width: 8),
            _buildTab('tab_past', controller),
            const SizedBox(width: 8),
            _buildTab('tab_created_by_me', controller),
          ],
        ),
      ),
    );
  }

  Widget _buildTab(String key, MeetupController controller) {
    final isSelected = controller.selectedTab.value == key;
    return GestureDetector(
      onTap: () => controller.selectTab(key),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFFFD1AA) : Colors.transparent,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          key.tr,
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: isSelected ? const Color(0xFFD97706) : Colors.grey,
          ),
        ),
      ),
    );
  }

  Widget _buildMeetupItem(
    int index,
    IconData icon,
    String title,
    String time,
    String location,
    String attendees,
    Color bgColor,
    Color iconColor,
    bool isSelected,
    MeetupController controller,
  ) {
    return GestureDetector(
      onTap: () {
        controller.selectMeetup(index);
        Get.toNamed('/meetup-details');
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? Color(0xffC67C4E) : AppColors.borderColor,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: bgColor,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 12,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        time,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(
                        Icons.location_on_outlined,
                        size: 12,
                        color: Colors.grey,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        location,
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    attendees,
                    style: const TextStyle(
                      fontSize: 10,
                      color: Color(0xFF0D9488),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? Color(0xffC67C4E) : Colors.grey[300]!,
                  width: isSelected ? 8 : 2,
                ),
              ),
            ),
          ],
        ),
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
      currentIndex: 3, // Meetups
      onTap: (index) {
        if (index == 0) Get.offAllNamed('/home');
        if (index == 1) Get.toNamed('/find-parents');
        if (index == 2) Get.toNamed('/messages');
        if (index == 3) Get.toNamed('/meetups');
        if (index == 4) Get.toNamed('/profile');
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
          icon: const Icon(Icons.group),
          label: 'meetups'.tr,
        ),
        BottomNavigationBarItem(
          icon: const Icon(Icons.person_outline),
          label: 'profile'.tr,
        ),
      ],
    );
  }
}
