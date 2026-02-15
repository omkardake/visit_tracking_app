import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:visit_tracking_app/models/questionnaire_model.dart';
import 'package:visit_tracking_app/models/submission_model.dart';
import 'package:visit_tracking_app/services/storage_service.dart';

class QuestionnaireController extends GetxController {
  final LocalStorageService _storageService = Get.find<LocalStorageService>();
  final answers = <int, String>{}.obs; 
  var isSubmitting = false.obs;

  void selectAnswer(int questionId, String answer) {
    answers[questionId] = answer;
  }

  Future<void> submitQuestionnaire(Questionnaire questionnaire) async {
    if (answers.length != questionnaire.questions.length) {
      Get.snackbar('Error', 'Please answer all questions');
      return;
    }

    isSubmitting.value = true;
    try {
      Position position;
      try {
        position = await _determinePosition();
      } catch (e) {
        position = Position(
          longitude: 0,
          latitude: 0,
          timestamp: DateTime.now(),
          accuracy: 0,
          altitude: 0,
          heading: 0,
          speed: 0,
          speedAccuracy: 0,
          altitudeAccuracy: 0, 
          headingAccuracy: 0
        );
      }

      final submission = Submission(
        questionnaireId: questionnaire.id,
        questionnaireName: questionnaire.title,
        answers: Map<int, String>.from(answers),
        submissionDate: DateTime.now(),
        latitude: position.latitude,
        longitude: position.longitude,
        userEmail: _storageService.getUserSession() ?? '',
      );

      await _storageService.saveSubmission(submission);
      Get.back(result: true);
    } catch (e) {
      Get.snackbar('Error', 'Submission failed: $e');
    } finally {
      isSubmitting.value = false;
    }
  }

  Future<Position> _determinePosition() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return Future.error('Location services are disabled.');
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Location permissions are denied');
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return Future.error('Location permissions are permanently denied, we cannot request permissions.');
    }

    return await Geolocator.getCurrentPosition();
  }
}
