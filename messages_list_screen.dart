import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'controllers/utills/app_colors.dart';

class MessagesListScreen extends StatelessWidget {
  const MessagesListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> messages = [
      {
        'name': 'Sarah M.',
        'lastMessage': 'msg_3'.tr,
        'time': '2:14 PM',
        'unread': 2,
        'url': 'https://i.pravatar.cc/150?u=sarah',
      },
      {
        'name': 'Marcus K.',
        'lastMessage': 'msg_marcus'.tr,
        'time': 'yesterday'.tr,
        'unread': 0,
        'url': 'https://i.pravatar.cc/150?u=marcus',
      },
      {
        'name': 'Jessica R.',
        'lastMessage': 'msg_jessica'.tr,
        'time': 'monday'.tr,
        'unread': 0,
        'url': 'https://i.pravatar.cc/150?u=jessica',
      },
    ];

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.backgroundColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text(
          'messages_title'.tr,
          style: const TextStyle(
            color: Color(0xFF1A1A1A),
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_note, color: Colors.black),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(24.0),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.borderColor),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: TextField(
                decoration: InputDecoration(
                  icon: const Icon(Icons.search, color: Color(0xFFFFD1AA)),
                  hintText: 'search_messages'.tr,
                  hintStyle: const TextStyle(color: Colors.grey, fontSize: 14),
                  border: InputBorder.none,
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.separated(
              itemCount: messages.length,
              separatorBuilder: (context, index) =>
                  const Divider(height: 1, indent: 80),
              itemBuilder: (context, index) {
                final m = messages[index];
                return ListTile(
                  onTap: () => Get.toNamed('/chat'),
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 8,
                  ),
                  leading: CircleAvatar(
                    radius: 28,
                    backgroundImage: NetworkImage(m['url']),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        m['name'],
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      Text(
                        m['time'],
                        style: const TextStyle(
                          fontSize: 12,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                  subtitle: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          m['lastMessage'],
                          style: const TextStyle(
                            fontSize: 14,
                            color: Colors.grey,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      if (m['unread'] > 0)
                        Container(
                          padding: const EdgeInsets.all(8),
                          decoration: const BoxDecoration(
                            color: Color(0xFFF97316),
                            shape: BoxShape.circle,
                          ),
                          child: Text(
                            m['unread'].toString(),
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return BottomNavigationBar(
      type: BottomNavigationBarType.fixed,
      selectedItemColor: const Color(0xFFD97706),
      unselectedItemColor: Colors.grey,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      currentIndex: 2,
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
          icon: const Icon(Icons.chat_bubble),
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
