import 'package:get/get.dart';
import 'package:visit_tracking_app/controllers/auth_controller.dart';
import 'package:visit_tracking_app/models/submission_model.dart';
import 'package:visit_tracking_app/services/storage_service.dart';

class ProfileController extends GetxController {
  final LocalStorageService _storageService = Get.find<LocalStorageService>();
  final AuthController _authController = Get.find<AuthController>();

  var submissions = <Submission>[].obs;
  var userEmail = ''.obs;

  @override
  void onInit() {
    super.onInit();
    loadProfile();
  }

  void loadProfile() {
    userEmail.value = _storageService.getUserSession() ?? 'Guest';
    final history = _storageService.getSubmissions();
    final userHistory = history.where((s) => s.userEmail == userEmail.value).toList();
    submissions.assignAll(userHistory.reversed.toList()); 
  }

  void logout() {
    _authController.logout();
  }
}
