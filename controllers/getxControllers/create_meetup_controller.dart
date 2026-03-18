import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class CreateMeetupController extends GetxController {
  final selectedDate = Rxn<DateTime>();
  final selectedTime = Rxn<TimeOfDay>();
  final selectedLocation = "".obs;
  final selectedType = "type_indoor".obs;

  String get dateText => selectedDate.value != null
      ? DateFormat('MMM dd, yyyy').format(selectedDate.value!)
      : 'date_hint'.tr;

  String get timeText => selectedTime.value != null
      ? selectedTime.value!.format(Get.context!)
      : 'time_hint'.tr;

  void selectType(String typeKey) {
    selectedType.value = typeKey;
  }

  Future<void> pickDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedDate.value ?? DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      selectedDate.value = picked;
    }
  }

  Future<void> pickTime(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: selectedTime.value ?? TimeOfDay.now(),
    );
    if (picked != null) {
      selectedTime.value = picked;
    }
  }
}
