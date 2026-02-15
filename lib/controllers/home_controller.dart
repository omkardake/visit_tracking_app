import 'package:get/get.dart';
import 'package:visit_tracking_app/models/questionnaire_model.dart';
import 'package:visit_tracking_app/services/api_service.dart';

class HomeController extends GetxController {
  final MockApiService _apiService = Get.find<MockApiService>();

  var questionnaires = <Questionnaire>[].obs;
  var isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    fetchQuestionnaires();
  }

  void fetchQuestionnaires() async {
    isLoading.value = true;
    try {
      final list = await _apiService.getQuestionnaires();
      questionnaires.assignAll(list);
    } catch (e) {
      Get.snackbar('Error', 'Failed to load questionnaires');
    } finally {
      isLoading.value = false;
    }
  }
}
