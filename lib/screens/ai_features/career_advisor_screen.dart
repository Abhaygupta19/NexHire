import 'package:flutter/material.dart';

class CareerAdvisorScreen extends StatefulWidget {
  const CareerAdvisorScreen({super.key});

  @override
  State<CareerAdvisorScreen> createState() =>
      _CareerAdvisorScreenState();
}

class _CareerAdvisorScreenState
    extends State<CareerAdvisorScreen> {

  final TextEditingController educationController =
  TextEditingController();

  final TextEditingController skillsController =
  TextEditingController();

  final TextEditingController interestsController =
  TextEditingController();

  final TextEditingController experienceController =
  TextEditingController();

  bool isAnalyzing = false;

  List<String> recommendedCareers = [];

  String careerAdvice = '';

  Future<void> getCareerAdvice() async {
    if (skillsController.text.trim().isEmpty ||
        interestsController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter skills and interests",
          ),
        ),
      );
      return;
    }

    setState(() {
      isAnalyzing = true;
      recommendedCareers.clear();
      careerAdvice = '';
    });

    await Future.delayed(
      const Duration(seconds: 2),
    );

    setState(() {
      recommendedCareers = [
        "Flutter Developer",
        "Mobile App Developer",
        "Software Engineer",
        "AI Engineer",
        "Product Engineer",
      ];

      careerAdvice = '''
Based on your skills, interests, and experience, you have strong potential in software development and emerging AI technologies.

Recommended next steps:
• Build real-world projects.
• Create a strong GitHub portfolio.
• Practice coding interviews.
• Learn advanced system design.
• Gain experience through internships or freelance projects.

Focus on continuous learning and networking to accelerate your career growth.
''';

      isAnalyzing = false;
    });
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    educationController.dispose();
    skillsController.dispose();
    interestsController.dispose();
    experienceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "AI Career Advisor",
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          16,
        ),
        child: Column(
          children: [

            buildTextField(
              label: "Education",
              controller:
              educationController,
            ),

            buildTextField(
              label:
              "Skills (comma separated)",
              controller:
              skillsController,
              maxLines: 3,
            ),

            buildTextField(
              label:
              "Interests (comma separated)",
              controller:
              interestsController,
              maxLines: 3,
            ),

            buildTextField(
              label:
              "Experience Summary",
              controller:
              experienceController,
              maxLines: 4,
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(
                  Icons.psychology,
                ),
                label: const Text(
                  "Get Career Advice",
                ),
                onPressed:
                isAnalyzing
                    ? null
                    : getCareerAdvice,
              ),
            ),

            const SizedBox(height: 25),

            if (isAnalyzing)
              const CircularProgressIndicator(),

            if (recommendedCareers
                .isNotEmpty) ...[

              Card(
                elevation: 3,
                child: Padding(
                  padding:
                  const EdgeInsets.all(
                    16,
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [

                      const Text(
                        "Recommended Careers",
                        style:
                        TextStyle(
                          fontSize: 20,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children:
                        recommendedCareers
                            .map(
                              (career) =>
                              Chip(
                                label:
                                Text(
                                  career,
                                ),
                              ),
                        )
                            .toList(),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Card(
                elevation: 3,
                child: Padding(
                  padding:
                  const EdgeInsets.all(
                    16,
                  ),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [

                      const Text(
                        "AI Career Guidance",
                        style:
                        TextStyle(
                          fontSize: 20,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      Text(
                        careerAdvice,
                        style:
                        const TextStyle(
                          height: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}