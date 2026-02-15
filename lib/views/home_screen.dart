import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visit_tracking_app/controllers/auth_controller.dart';
import 'package:visit_tracking_app/controllers/home_controller.dart';
import 'package:visit_tracking_app/routes/app_pages.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final HomeController homeController = Get.put(HomeController());
    Get.find<AuthController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Questionnaires'),
        centerTitle: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Get.toNamed(Routes.PROFILE),
          ),
        ],
      ),
      body: Obx(() {
        if (homeController.isLoading.value) {
          return const Center(child: CircularProgressIndicator());
        }

        if (homeController.questionnaires.isEmpty) {
          return Center(
            child: Text(
              'No questionnaires available.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          );
        }

        return ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: homeController.questionnaires.length,
          itemBuilder: (context, index) {
            final questionnaire = homeController.questionnaires[index];
            return Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                title: Text(
                  questionnaire.title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 8.0),
                  child: Text(questionnaire.description),
                ),
                trailing: Icon(Icons.arrow_forward_ios, color: Theme.of(context).primaryColor),
                onTap: () async {
                  final result = await Get.toNamed(Routes.QUESTIONNAIRE, arguments: questionnaire);
                  if (result == true) {
                    Get.snackbar(
                      'Success',
                      'Questionnaire submitted successfully!',
                      snackPosition: SnackPosition.BOTTOM,
                      backgroundColor: Colors.green,
                      colorText: Colors.white,
                      margin: const EdgeInsets.all(16),
                      duration: const Duration(seconds: 2),
                    );
                  }
                },
              ),
            );
          },
        );
      }),
    );
  }
}
