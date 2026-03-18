import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';

import 'controllers/getxControllers/location_controller.dart';
import 'controllers/getxControllers/profile_controller.dart';
import 'controllers/utills/app_colors.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final locationController = Get.find<LocationController>();
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      body: SafeArea(
        child: Container(
          height: size.height,
          width: size.width,
          decoration: const BoxDecoration(color: AppColors.backgroundColor),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 24),
                // Header
                _buildHeader(),
                const SizedBox(height: 32),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    GestureDetector(
                      onTap: () => Get.toNamed('/location'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        constraints: BoxConstraints(maxWidth: size.width * 0.7),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(
                              Icons.location_on_outlined,
                              color: Color(0xFFF97316),
                              size: 18,
                            ),
                            const SizedBox(width: 8),
                            Flexible(
                              child: Obx(
                                () => Text(
                                  locationController.selectedLocation.value.tr,
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFFF97316),
                                  ),
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 24),

                // Welcome Card
                _buildWelcomeCard(),
                const SizedBox(height: 24),

                // Action Buttons
                Row(
                  children: [
                    Expanded(
                      child: _buildActionButton(
                        icon: Icons.person_search_outlined,
                        iconColor: const Color(0xFF0D9488),
                        iconBgColor: const Color(0xFFE6F4F1),
                        label: 'find_parents'.tr,
                        onTap: () => Get.toNamed('/find-parents'),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: _buildActionButton(
                        icon: Icons.add_circle_outline,
                        iconColor: const Color(0xFFD97706),
                        iconBgColor: const Color(0xFFFFF7ED),
                        label: 'create_meetup'.tr,
                        onTap: () => Get.toNamed('/create-meetup'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Your Meetups Section
                _buildSectionTitle('your_meetups'.tr, 'see_all'.tr),
                const SizedBox(height: 16),
                _buildMeetupCard(
                  title: 'playground_playdate'.tr,
                  time: "10:00 AM - 12:00 PM",
                  location: "Central Park, Kids Zone",
                  badge: 'tomorrow'.tr,
                  badgeColor: AppColors.badgeGreen,
                  badgeTextColor: AppColors.badgeGreenText,
                  leftBorderColor: const Color(0xFFE6F4F1),
                ),
                const SizedBox(height: 16),
                _buildMeetupCard(
                  title: 'coffee_morning'.tr,
                  time: "09:30 AM - 11:00 AM",
                  location: "Bean & Leaf Cafe",
                  badge: 'today'.tr,
                  badgeColor: AppColors.badgeOrange,
                  badgeTextColor: AppColors.badgeOrangeText,
                  leftBorderColor: const Color(0xFFF97316),
                ),
                const SizedBox(height: 24),

                // Active in Your Zone Section
                _buildSectionTitle('active_in_zone'.tr),
                const SizedBox(height: 16),
                _buildActiveSection(),
                const SizedBox(height: 32),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Column(
      children: [
        Center(
          child: Column(
            children: [
              Image.asset(
                'assets/images/halflogo.png',
                height: 60,
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE6EAE8), // Match the background
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: const Icon(
                      Icons.people,
                      size: 40,
                      color: Color(0xFF6383A8),
                    ),
                  );
                },
              ),
              const SizedBox(height: 12),
              SvgPicture.asset("assets/svgs/home_screen.svg"),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF94E3CE), // Light green-teal
            Color(0xFFF3EED3), // Fades to a light beige
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 30,
                backgroundImage: NetworkImage(
                  'https://i.pravatar.cc/150?u=sarah',
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'good_morning'.tr,
                      style: TextStyle(color: Colors.grey[600], fontSize: 16),
                    ),
                    FittedBox(
                      child: Obx(
                        () => Text(
                          'Hello, ${Get.find<ProfileController>().name.value}!',
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1A1A1A),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.calendar_month,
                    color: Color(0xFFF97316),
                    size: 20,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'upcoming_meetups'.tr,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                      decoration: TextDecoration.underline,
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

  Widget _buildActionButton({
    required IconData icon,
    required Color iconColor,
    required Color iconBgColor,
    required String label,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: iconBgColor,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: iconColor, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, [String? actionLabel]) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1A1A1A),
          ),
        ),
        if (actionLabel != null)
          GestureDetector(
            onTap: () => Get.toNamed('/meetups'),
            child: Text(
              actionLabel,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: Color(0xFFD97706),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildMeetupCard({
    required String title,
    required String time,
    required String location,
    required String badge,
    required Color badgeColor,
    required Color badgeTextColor,
    Color? leftBorderColor,
  }) {
    return GestureDetector(
      onTap: () => Get.toNamed('/meetup-details'),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.02),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              border: leftBorderColor != null
                  ? Border(left: BorderSide(color: leftBorderColor, width: 4))
                  : null,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1A1A1A),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: badgeColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(
                        badge,
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: badgeTextColor,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(
                      Icons.access_time,
                      size: 16,
                      color: Color(0xFF0D9488),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      time,
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      size: 16,
                      color: Color(0xFF0D9488),
                    ),
                    const SizedBox(width: 8),
                    Text(
                      location,
                      style: TextStyle(color: Colors.grey[600], fontSize: 13),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // Participant Avatars
                    SizedBox(
                      width: 100,
                      height: 32,
                      child: Stack(
                        children:
                            List.generate(3, (index) {
                              return Positioned(
                                left: index * 20.0,
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Colors.white,
                                  child: CircleAvatar(
                                    radius: 14,
                                    backgroundImage: NetworkImage(
                                      'https://i.pravatar.cc/150?u=user$index',
                                    ),
                                  ),
                                ),
                              );
                            }) +
                            [
                              Positioned(
                                left: 60,
                                child: CircleAvatar(
                                  radius: 16,
                                  backgroundColor: Colors.white,
                                  child: CircleAvatar(
                                    radius: 14,
                                    backgroundColor: const Color(0xFFF3F4F6),
                                    child: const Text(
                                      '+3',
                                      style: TextStyle(
                                        fontSize: 10,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                      ),
                    ),
                    // Chat Button
                    GestureDetector(
                      onTap: () => Get.toNamed('/chat'),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFF7ED),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFFFEDD5)),
                        ),
                        child: const Row(
                          children: [
                            Icon(
                              Icons.chat_bubble_outline,
                              size: 16,
                              color: Color(0xFFD97706),
                            ),
                            SizedBox(width: 8),
                            const Text(
                              'Chat',
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFFD97706),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildActiveSection() {
    final List<Map<String, String>> members = [
      {'name': 'Mike', 'url': 'https://i.pravatar.cc/150?u=mike'},
      {'name': 'Anna', 'url': 'https://i.pravatar.cc/150?u=anna'},
      {'name': 'Elena', 'url': 'https://i.pravatar.cc/150?u=elena'},
      {'name': 'John', 'url': 'https://i.pravatar.cc/150?u=john'},
      {'name': 'Jane', 'url': 'https://i.pravatar.cc/150?u=jane'},
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: members
            .map(
              (m) => Padding(
                padding: const EdgeInsets.only(right: 20.0),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: const Color(0xFFE2E8F0),
                              width: 2,
                            ), // Subtle grey border from image
                          ),
                          child: CircleAvatar(
                            radius: 30,
                            backgroundImage: NetworkImage(m['url']!),
                          ),
                        ),
                        Positioned(
                          right: 4,
                          bottom: 4,
                          child: Container(
                            width: 14,
                            height: 14,
                            decoration: BoxDecoration(
                              color: (m['name'] == 'Elena')
                                  ? const Color(0xFFFACC15) // Yellow/orange dot
                                  : const Color(0xFF22C55E), // Green dot
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      m['name']!,
                      style: const TextStyle(fontSize: 12, color: Colors.grey),
                    ),
                  ],
                ),
              ),
            )
            .toList(),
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
      currentIndex: 0,
      onTap: (index) {
        if (index == 0) Get.offNamed('/home');
        if (index == 1) Get.toNamed('/find-parents');
        if (index == 2) Get.toNamed('/messages');
        if (index == 3) Get.toNamed('/meetups');
        if (index == 4) Get.toNamed('/profile');
      },
      items: [
        BottomNavigationBarItem(
          icon: const Icon(Icons.home_outlined),
          activeIcon: const Icon(Icons.home),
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
          icon: const Icon(Icons.person_outline),
          label: 'profile'.tr,
        ),
      ],
    );
  }
}
