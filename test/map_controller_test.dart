import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:parently_app/controllers/getxControllers/map_controller.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('NearbyMapController Tests', () {
    late NearbyMapController controller;

    setUp(() {
      controller = Get.put(NearbyMapController());
    });

    tearDown(() {
      Get.delete<NearbyMapController>();
    });

    test('Initial state should be loading', () {
      expect(controller.isLoading.value, isTrue);
    });

    test('Initial location should be Stockholm', () {
      expect(controller.userLocation.value.latitude, equals(59.3293));
      expect(controller.userLocation.value.longitude, equals(18.0686));
    });
  });
}
