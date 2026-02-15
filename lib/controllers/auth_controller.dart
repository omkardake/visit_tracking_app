import 'package:get/get.dart';
import 'package:visit_tracking_app/routes/app_pages.dart';
import 'package:visit_tracking_app/services/api_service.dart';
import 'package:visit_tracking_app/services/storage_service.dart';

class AuthController extends GetxController {
  final MockApiService _apiService = MockApiService();
  final LocalStorageService _storageService = Get.find<LocalStorageService>();

  var isLoading = false.obs;
  bool get isLoggedIn => _storageService.isLoggedIn();


  Future<void> login(String email, String password) async {
    isLoading.value = true;
    try {
      final user = await _apiService.login(email, password);
      if (user != null) {
        await _storageService.saveUserSession(user.email);
        Get.offAllNamed(Routes.HOME);
      } else {
        Get.snackbar('Error', 'Invalid email or password');
      }
    } catch (e) {
      Get.snackbar('Error', 'Login failed: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> register(String email, String password, String confirmPassword) async {
    isLoading.value = true;
    try {
      final success = await _apiService.register(email, password, confirmPassword);
      if (success) {
        Get.snackbar('Success', 'Account created successfully');
        Get.offNamed(Routes.LOGIN);
      } else {
        Get.snackbar('Error', 'User already exists');
      }
    } catch (e) {
      Get.snackbar('Error', 'Registration failed: $e');
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> logout() async {
    await _storageService.clearSession();
    Get.offAllNamed(Routes.LOGIN);
  }
}
