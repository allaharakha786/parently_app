import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:parently_app/controllers/getxControllers/auth_controller.dart';
import 'package:parently_app/services/localization_service.dart';
import 'controllers/utills/app_colors.dart';
import 'controllers/getxControllers/profile_controller.dart';
import 'widgets/common_button.dart';
import 'widgets/common_input_field.dart';
import 'widgets/section_header.dart';

class ProfileSetupScreen extends StatelessWidget {
  const ProfileSetupScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localizationService = LocalizationService.to;

    // GetX lazy initial binding could be used in main.dart or here
    final controller = Get.put(ProfileController());
    AuthContollers authController = Get.find<AuthContollers>();

    final List<String> childAgeOptions = ['0-2', '2-5', '5-8', '8+'];
    Size size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        elevation: 0,
        backgroundColor: AppColors.backgroundColor,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0),
        child: Form(
          key: controller.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SectionHeader(
                title: 'tell_us_about'.tr,
                subtitle: 'complete_your_profile'.tr,
                showProgress: true,
                progressPercent: 0.33,
              ),
              const SizedBox(height: 32),
              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  "language".tr,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Container(
                width: size.width,
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  border: Border.all(color: AppColors.borderColor),
                  color: const Color.fromARGB(255, 249, 249, 250),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: DropdownButtonHideUnderline(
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
              ),
              const SizedBox(height: 20),

              CommonInputField(
                label: 'name_or_alias'.tr,
                hintText: 'Sarah M.',
                controller: controller.nameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'name_required'.tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              CommonInputField(
                label: 'email_optional'.tr,
                hintText: 'your@email.com',
                helperText: 'wont_share'.tr,
                controller: controller.emailController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'email_required'.tr;
                  }
                  if (!GetUtils.isEmail(value)) {
                    return 'invalid_email'.tr;
                  }
                  return null;
                },
              ),
              const SizedBox(height: 20),

              Padding(
                padding: const EdgeInsets.only(bottom: 8.0),
                child: Text(
                  'child_ages'.tr,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
              ),
              Obx(
                () => Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: childAgeOptions.map((age) {
                    final isSelected = controller.isAgeSelected(age);
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 4.0),
                        child: GestureDetector(
                          onTap: () => controller.selectAge(age),
                          child: Container(
                            height: 56,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppColors.accentOrange
                                  : const Color(0xFFF3F4F6),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              age,
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: isSelected
                                    ? Colors.white
                                    : AppColors.textPrimary,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                ),
              ),
              const SizedBox(height: 24),

              Obx(
                () => CommonInputField(
                  label: 'create_password'.tr,
                  hintText: 'Password123',
                  isPassword: true,
                  obscureText: controller.obscurePassword.value,
                  onSuffixTap: controller.togglePasswordVisibility,
                  controller: controller.passwordController,
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'password_required'.tr;
                    }
                    if (value.length < 6) {
                      return 'password_too_short'.tr;
                    }
                    return null;
                  },
                ),
              ),
              const SizedBox(height: 12),

              Obx(
                () => _buildStrengthMeter(
                  controller.passwordStrength.value,
                  controller.passwordStrengthText.value,
                  controller.passwordColor.value,
                ),
              ),
              const SizedBox(height: 24),

              _buildPrivateInfoBox(),
              const SizedBox(height: 32),

              Obx(
                () => CommonButton(
                  text: 'create_profile'.tr,
                  isLoading: authController.signUpLoading.value,
                  onPressed: () async {
                    if (controller.formKey.currentState!.validate()) {
                      bool success = await authController.signUpUserController(
                        fullName: controller.nameController.text,
                        email: controller.emailController.text,
                        password: controller.passwordController.text,
                        language: localizationService.languageCode,
                        child: [controller.selectedAge.value],
                      );
                      if (success) {
                        Get.toNamed('/location', arguments: {'fromSetup': true});
                      }
                    }
                  },
                  backgroundColor: AppColors.accentOrange,
                  icon: Icons.arrow_forward,
                ),
              ),
              const SizedBox(height: 16),

              Center(
                child: RichText(
                  text: TextSpan(
                    text: 'already_have_account'.tr,
                    style: const TextStyle(color: AppColors.textSecondary),
                    children: [
                      TextSpan(
                        text: 'sign_in'.tr,
                        style: TextStyle(
                          color: AppColors.accentOrange,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStrengthMeter(double strength, String label, Color color) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
              flex: (strength * 10).round(),
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(width: 4),
            Expanded(
              flex: ((1.0 - strength) * 10).round(),
              child: Container(
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFFF3F4F6),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Icon(Icons.info_outline, size: 14, color: color),
            const SizedBox(width: 4),
            Text(
              strength < 1.0 ? 'add_symbols'.tr : 'strong_password'.tr,
              style: TextStyle(fontSize: 11, color: color),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildPrivateInfoBox() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFE8F2EF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: const Color(0xFFC1DED3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.lock_outline, color: Color(0xFF0D9488)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'private_secure'.tr,
              style: const TextStyle(fontSize: 12, color: Color(0xFF0D9488)),
            ),
          ),
        ],
      ),
    );
  }
}
