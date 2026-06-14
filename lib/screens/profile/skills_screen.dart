import 'package:flutter/material.dart';

class SkillsScreen extends StatefulWidget {
  const SkillsScreen({super.key});

  @override
  State<SkillsScreen> createState() =>
      _SkillsScreenState();
}

class _SkillsScreenState extends State<SkillsScreen> {

  final TextEditingController skillController =
  TextEditingController();

  final List<String> skills = [
    "Flutter",
    "Dart",
    "REST API",
    "Git",
    "Firebase",
  ];

  void addSkill() {
    final skill =
    skillController.text.trim();

    if (skill.isEmpty) return;

    if (!skills.contains(skill)) {
      setState(() {
        skills.add(skill);
      });
    }

    skillController.clear();
  }

  void removeSkill(String skill) {
    setState(() {
      skills.remove(skill);
    });
  }

  @override
  void dispose() {
    skillController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Skills",
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [

            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller:
                    skillController,
                    decoration:
                    InputDecoration(
                      hintText:
                      "Add a skill",
                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(
                          12,
                        ),
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                ElevatedButton(
                  onPressed: addSkill,
                  child: const Text(
                    "Add",
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),

            Card(
              child: Padding(
                padding:
                const EdgeInsets.all(
                  16,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    const Text(
                      "Your Skills",
                      style: TextStyle(
                        fontSize: 18,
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
                      skills.map(
                            (skill) {
                          return Chip(
                            label:
                            Text(skill),
                            deleteIcon:
                            const Icon(
                              Icons.close,
                            ),
                            onDeleted: () =>
                                removeSkill(
                                  skill,
                                ),
                          );
                        },
                      ).toList(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Card(
              child: Padding(
                padding:
                const EdgeInsets.all(
                  16,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: const [

                    Text(
                      "AI Suggestions",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    SizedBox(
                      height: 10,
                    ),

                    ListTile(
                      leading: Icon(
                        Icons.lightbulb,
                      ),
                      title: Text(
                        "State Management",
                      ),
                    ),

                    ListTile(
                      leading: Icon(
                        Icons.lightbulb,
                      ),
                      title: Text(
                        "System Design",
                      ),
                    ),

                    ListTile(
                      leading: Icon(
                        Icons.lightbulb,
                      ),
                      title: Text(
                        "CI/CD",
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(
                  Icons.save,
                ),
                label: const Text(
                  "Save Skills",
                ),
                onPressed: () {
                  ScaffoldMessenger.of(
                    context,
                  ).showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Skills saved successfully",
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}