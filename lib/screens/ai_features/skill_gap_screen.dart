import 'package:flutter/material.dart';

class SkillGapScreen extends StatefulWidget {
  const SkillGapScreen({super.key});

  @override
  State<SkillGapScreen> createState() =>
      _SkillGapScreenState();
}

class _SkillGapScreenState
    extends State<SkillGapScreen> {

  final TextEditingController currentSkillsController =
  TextEditingController();

  final TextEditingController targetRoleController =
  TextEditingController();

  bool isAnalyzing = false;

  List<String> matchedSkills = [];
  List<String> missingSkills = [];
  List<String> recommendations = [];

  Future<void> analyzeSkills() async {
    if (currentSkillsController.text.trim().isEmpty ||
        targetRoleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter your skills and target role",
          ),
        ),
      );
      return;
    }

    setState(() {
      isAnalyzing = true;
      matchedSkills.clear();
      missingSkills.clear();
      recommendations.clear();
    });

    await Future.delayed(
      const Duration(seconds: 2),
    );

    final userSkills =
    currentSkillsController.text
        .toLowerCase()
        .split(',')
        .map((e) => e.trim())
        .toList();

    final requiredSkills = [
      "flutter",
      "dart",
      "firebase",
      "rest api",
      "git",
      "state management",
      "system design",
    ];

    matchedSkills = requiredSkills
        .where((skill) => userSkills.contains(skill))
        .toList();

    missingSkills = requiredSkills
        .where((skill) => !userSkills.contains(skill))
        .toList();

    recommendations = [
      "Complete advanced Flutter projects",
      "Learn System Design fundamentals",
      "Practice API integration",
      "Build a portfolio on GitHub",
      "Prepare for technical interviews",
    ];

    setState(() {
      isAnalyzing = false;
    });
  }

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(
        top: 20,
        bottom: 10,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget buildSkillChip(
      String skill,
      Color color,
      ) {
    return Chip(
      label: Text(skill),
      backgroundColor: color.withOpacity(0.15),
      side: BorderSide(color: color),
    );
  }

  @override
  void dispose() {
    currentSkillsController.dispose();
    targetRoleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Skill Gap Analyzer",
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          16,
        ),
        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

            TextField(
              controller:
              currentSkillsController,
              maxLines: 3,
              decoration: InputDecoration(
                labelText:
                "Current Skills (comma separated)",
                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 16),

            TextField(
              controller:
              targetRoleController,
              decoration: InputDecoration(
                labelText: "Target Role",
                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius.circular(12),
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(
                  Icons.analytics,
                ),
                label: const Text(
                  "Analyze Skill Gap",
                ),
                onPressed:
                isAnalyzing
                    ? null
                    : analyzeSkills,
              ),
            ),

            const SizedBox(height: 20),

            if (isAnalyzing)
              const Center(
                child:
                CircularProgressIndicator(),
              ),

            if (!isAnalyzing &&
                (matchedSkills.isNotEmpty ||
                    missingSkills.isNotEmpty)) ...[

              buildSectionTitle(
                "Matched Skills",
              ),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children:
                matchedSkills
                    .map(
                      (skill) =>
                      buildSkillChip(
                        skill,
                        Colors.green,
                      ),
                )
                    .toList(),
              ),

              buildSectionTitle(
                "Missing Skills",
              ),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children:
                missingSkills
                    .map(
                      (skill) =>
                      buildSkillChip(
                        skill,
                        Colors.red,
                      ),
                )
                    .toList(),
              ),

              buildSectionTitle(
                "Recommendations",
              ),

              Card(
                child: Column(
                  children:
                  recommendations.map(
                        (item) {
                      return ListTile(
                        leading: const Icon(
                          Icons.lightbulb,
                        ),
                        title: Text(item),
                      );
                    },
                  ).toList(),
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
                        "AI Career Insight",
                        style:
                        TextStyle(
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        "You already possess ${matchedSkills.length} important skills. Focus on learning ${missingSkills.join(', ')} to improve your chances of becoming a successful ${targetRoleController.text}.",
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