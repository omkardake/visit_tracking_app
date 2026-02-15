import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visit_tracking_app/controllers/questionnaire_controller.dart';
import 'package:visit_tracking_app/models/questionnaire_model.dart';

class QuestionnaireScreen extends StatelessWidget {
  final Questionnaire questionnaire;

  const QuestionnaireScreen({super.key, required this.questionnaire});

  @override
  Widget build(BuildContext context) {
    final QuestionnaireController controller = Get.put(QuestionnaireController());

    return Scaffold(
      appBar: AppBar(title: Text(questionnaire.title)),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: questionnaire.questions.length,
              itemBuilder: (context, index) {
                final question = questionnaire.questions[index];
                return Card(
                  margin: const EdgeInsets.only(bottom: 16),
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${index + 1}. ${question.questionText}',
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 8),
                        ...question.options.map((option) {
                          return Obx(() {
                            final isSelected =
                                controller.answers[question.id] == option;
                            return RadioListTile<String>(
                              title: Text(option),
                              value: option,
                              groupValue: controller.answers[question.id],
                              onChanged: (val) {
                                if (val != null) {
                                  controller.selectAnswer(question.id, val);
                                }
                              },
                              activeColor: Colors.blueAccent,
                              selected: isSelected,
                            );
                          });
                        }).toList(),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Obx(() => SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: controller.isSubmitting.value
                        ? null
                        : () => controller.submitQuestionnaire(questionnaire),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: controller.isSubmitting.value
                        ? const CircularProgressIndicator()
                        : const Text('Submit', style: TextStyle(fontSize: 18)),
                  ),
                )),
          ),
        ],
      ),
    );
  }
}
