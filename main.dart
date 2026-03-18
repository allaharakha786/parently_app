import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_maps_flutter_android/google_maps_flutter_android.dart';
import 'package:google_maps_flutter_platform_interface/google_maps_flutter_platform_interface.dart';
import 'package:parently_app/controllers/getxControllers/auth_controller.dart';
import 'package:parently_app/controllers/getxControllers/profile_controller.dart';
import 'package:parently_app/controllers/utills/my_shared_preference.dart';
import 'welcome_screen.dart';
import 'profile_setup_screen.dart';
import 'location_selection_screen.dart';
import 'home_screen.dart';
import 'find_parents_screen.dart';
import 'create_meetup_screen.dart';
import 'meetup_details_screen.dart';
import 'meetups_list_screen.dart';
import 'messages_list_screen.dart';
import 'chat_screen.dart';
import 'self_profile_screen.dart';
import 'public_profile_screen.dart';
import 'edit_profile_screen.dart';
import 'forgot_password_screen.dart';
import 'verification_code_screen.dart';
import 'success_screen.dart';
import 'login_screen.dart';
import 'map_screen.dart';
import 'app_translations.dart';
import 'controllers/utills/app_colors.dart';
import 'services/localization_service.dart';
import 'controllers/getxControllers/location_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Google Maps Renderer
  final GoogleMapsFlutterPlatform mapsImplementation =
      GoogleMapsFlutterPlatform.instance;
  if (mapsImplementation is GoogleMapsFlutterAndroid) {
    mapsImplementation.useAndroidViewSurface = true;
    await mapsImplementation.initializeWithRenderer(AndroidMapRenderer.latest);
  }
  final localizationService = Get.put(LocalizationService());
  ProfileController profileController = Get.put(ProfileController());
  AuthContollers authController = Get.put(AuthContollers());

  await localizationService.init();
  await MySharedPreferences.init();

  Get.put(LocationController(), permanent: true);
  runApp(const ParentlyApp());
}

class ParentlyApp extends StatelessWidget {
  const ParentlyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final localizationService = LocalizationService.to;
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Parently',
      theme: ThemeData(
        useMaterial3: true,
        primaryColor: const Color(0xFF6383A8), // Restored from previous context
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6383A8),
          primary: const Color(0xFF6383A8),
          secondary: const Color(0xFFF97316),
        ),
        scaffoldBackgroundColor: AppColors.backgroundColor,
        fontFamily: 'Inter',
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: AppColors.backgroundColor,
          elevation: 0,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF1F2937),
          ),
          bodyLarge: TextStyle(color: Color(0xFF1F2937)),
          bodyMedium: TextStyle(color: Color(0xFF4B5563)),
        ),
      ),
      translations: AppTranslations(),
      locale: localizationService.currentLocale,
      fallbackLocale: LocalizationService.defaultLocale,
      initialRoute: '/',
      getPages: [
        GetPage(name: '/', page: () => const WelcomeScreen()),
        GetPage(name: '/setup', page: () => const ProfileSetupScreen()),
        GetPage(name: '/location', page: () => LocationSelectionScreen()),
        GetPage(name: '/home', page: () => HomeScreen()),
        GetPage(name: '/find-parents', page: () => const FindParentsScreen()),
        GetPage(name: '/create-meetup', page: () => const CreateMeetupScreen()),
        GetPage(
          name: '/meetup-details',
          page: () => const MeetupDetailsScreen(),
        ),
        GetPage(name: '/meetups', page: () => const MeetupsListScreen()),
        GetPage(name: '/messages', page: () => const MessagesListScreen()),
        GetPage(name: '/chat', page: () => const ChatScreen()),
        GetPage(name: '/profile', page: () => SelfProfileScreen()),
        GetPage(
          name: '/public-profile',
          page: () => const PublicProfileScreen(),
        ),
        GetPage(name: '/edit-profile', page: () => const EditProfileScreen()),
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(
          name: '/forgot-password',
          page: () => const ForgotPasswordScreen(),
        ),
        GetPage(
          name: '/verification',
          page: () => const VerificationCodeScreen(),
        ),
        GetPage(name: '/success', page: () => const SuccessScreen()),
        GetPage(name: '/map', page: () => const MapScreen()),
      ],
    );
  }
}
