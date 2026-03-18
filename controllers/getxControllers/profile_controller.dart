import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileController extends GetxController {
  final name = "".obs;
  final email = "".obs;
  final password = "".obs;
  final selectedAge = "5-8".obs; // Single age selection
  final obscurePassword = true.obs;
  final passwordStrength = 0.0.obs;
  final passwordStrengthText = "".obs;
  final Rx<Color> passwordColor = Colors.grey.obs;

  late TextEditingController nameController;
  late TextEditingController emailController;
  late TextEditingController passwordController;
  final formKey = GlobalKey<FormState>();

  @override
  void onInit() {
    super.onInit();
    nameController = TextEditingController();
    emailController = TextEditingController();
    passwordController = TextEditingController();

    nameController.addListener(() {
      name.value = nameController.text;
    });
    emailController.addListener(() {
      email.value = emailController.text;
    });
    passwordController.addListener(() {
      onPasswordChanged(passwordController.text);
    });
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  final pushNotifications = true.obs;
  final discoveryMode = true.obs;

  void togglePushNotifications(bool val) {
    pushNotifications.value = val;
  }

  void toggleDiscoveryMode(bool val) {
    discoveryMode.value = val;
  }

  void togglePasswordVisibility() {
    obscurePassword.toggle();
  }

  void selectAge(String age) {
    selectedAge.value = age;
  }

  bool isAgeSelected(String age) {
    return selectedAge.value == age;
  }

  void onPasswordChanged(String val) {
    password.value = val;
    // Real-time strength calculation
    if (val.isEmpty) {
      passwordStrength.value = 0.0;
      passwordStrengthText.value = "";
      passwordColor.value = Colors.grey;
    } else if (val.length < 6) {
      passwordStrength.value = 0.2;
      passwordStrengthText.value = "Weak";
      passwordColor.value = Colors.red;
    } else if (val.length < 10) {
      passwordStrength.value = 0.5;
      passwordStrengthText.value = "Fair";
      passwordColor.value = Color(0xFFD97706);
    } else {
      passwordStrength.value = 1.0;
      passwordStrengthText.value = "Strong";
      passwordColor.value = Colors.green;
    }
  }
}
