import 'package:get/get.dart';
import 'package:flutter/material.dart';

class FindParentsController extends GetxController {
  var selectedFilterIndex = 0.obs;

  final List<Map<String, dynamic>> filters = [
    {'label': 'age_filter', 'icon': Icons.check},
    {
      'label': 'downtown',
      'icon': Icons.location_on_outlined,
    }, // Changed from lock_outline to make it look "active" or selectable
    {'label': 'near_me', 'icon': Icons.near_me_outlined},
  ];

  final List<Map<String, dynamic>> allParents = [
    {
      'name': 'Jessica R.',
      'bio': 'mom_of_2',
      'tags': ['5-8 yrs', '8-12 yrs'],
      'online': true,
      'location': 'downtown',
      'url': 'https://i.pravatar.cc/150?u=jessica',
    },
    {
      'name': 'Marcus K.',
      'bio': 'dad_of_1',
      'tags': ['0-2 yrs'],
      'online': false,
      'location': 'near_me',
      'url': 'https://i.pravatar.cc/150?u=marcus',
    },
    {
      'name': 'Sarah L.',
      'bio': 'mom_of_3',
      'tags': ['2-5 yrs', '5-8 yrs', 'teens'],
      'online': true,
      'location': 'downtown',
      'url': 'https://i.pravatar.cc/150?u=sarah2',
    },
    {
      'name': 'David Chen',
      'bio': 'dad_of_2',
      'tags': ['8-12 yrs', 'teens'],
      'online': false,
      'location': 'near_me',
      'url': 'https://i.pravatar.cc/150?u=david',
    },
    {
      'name': 'Emma Larson',
      'bio': 'expecting',
      'tags': ['newborn'],
      'online': true,
      'location': 'downtown',
      'url': 'https://i.pravatar.cc/150?u=emma',
    },
  ];

  var filteredParents = <Map<String, dynamic>>[].obs;

  @override
  void onInit() {
    super.onInit();
    filterParents();
  }

  void selectFilter(int index) {
    selectedFilterIndex.value = index;
    filterParents();
  }

  void filterParents() {
    if (selectedFilterIndex.value == 0) {
      filteredParents.assignAll(allParents);
    } else if (selectedFilterIndex.value == 1) {
      filteredParents.assignAll(
        allParents.where((p) => p['location'] == 'downtown').toList(),
      );
    } else if (selectedFilterIndex.value == 2) {
      filteredParents.assignAll(
        allParents.where((p) => p['location'] == 'near_me').toList(),
      );
    }
  }
}
