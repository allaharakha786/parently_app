// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:parently_app/main.dart';
import 'package:get/get.dart';
import 'package:parently_app/services/localization_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('Welcome screen smoke test', (WidgetTester tester) async {
    // Mock SharedPreferences
    SharedPreferences.setMockInitialValues({});
    
    // Initialize LocalizationService
    final localizationService = Get.put(LocalizationService());
    await localizationService.init();

    // Build our app and trigger a frame.
    await tester.pumpWidget(const ParentlyApp());

    // Verify that the Welcome screen is shown.
    expect(find.text('Get Started'), findsOneWidget);
  });
}
