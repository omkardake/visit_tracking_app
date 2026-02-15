import 'package:hive_flutter/hive_flutter.dart';
import 'package:visit_tracking_app/models/submission_model.dart';

class LocalStorageService {
  static const String boxName = 'visit_tracking_box';
  static const String submissionBoxName = 'submissions_box';

  Future<void> init() async {
    await Hive.initFlutter();
    Hive.registerAdapter(SubmissionAdapter());
    await Hive.openBox(boxName);
    await Hive.openBox<Submission>(submissionBoxName);
  }

  Future<void> saveUserSession(String email) async {
    final box = Hive.box(boxName);
    await box.put('user_email', email);
    await box.put('is_logged_in', true);
  }

  String? getUserSession() {
    final box = Hive.box(boxName);
    return box.get('user_email');
  }

  bool isLoggedIn() {
    final box = Hive.box(boxName);
    return box.get('is_logged_in', defaultValue: false);
  }

  Future<void> clearSession() async {
    final box = Hive.box(boxName);
    await box.delete('user_email');
    await box.put('is_logged_in', false);
  }

  Future<void> saveSubmission(Submission submission) async {
    final box = Hive.box<Submission>(submissionBoxName);
    await box.add(submission);
  }

  List<Submission> getSubmissions() {
    final box = Hive.box<Submission>(submissionBoxName);
    return box.values.toList();
  }
}
