import 'package:get/get.dart';

class MeetupController extends GetxController {
  final selectedTab = 'tab_upcoming'.obs;
  final selectedMeetupIndex = 0.obs;

  void selectTab(String tab) {
    selectedTab.value = tab;
  }

  void selectMeetup(int index) {
    selectedMeetupIndex.value = index;
  }
}
