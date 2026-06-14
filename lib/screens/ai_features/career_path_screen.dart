import 'package:flutter/material.dart';

class CareerPathScreen extends StatefulWidget {
  const CareerPathScreen({super.key});

  @override
  State<CareerPathScreen> createState() =>
      _CareerPathScreenState();
}

class _CareerPathScreenState
    extends State<CareerPathScreen> {

  final TextEditingController roleController =
  TextEditingController();

  final TextEditingController experienceController =
  TextEditingController();

  bool isGenerating = false;
  List<Map<String, String>> roadmap = [];

  @override
  void dispose() {
    roleController.dispose();
    experienceController.dispose();
    super.dispose();
  }

  Future<void> generateRoadmap() async {
    if (roleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Please enter a target role",
          ),
        ),
      );
      return;
    }

    setState(() {
      isGenerating = true;
      roadmap.clear();
    });

    await Future.delayed(
      const Duration(seconds: 2),
    );

    setState(() {
      roadmap = [
        {
          "title": "Foundation Skills",
          "description":
          "Learn core concepts and fundamentals related to the role."
        },
        {
          "title": "Build Projects",
          "description":
          "Create real-world projects to strengthen practical knowledge."
        },
        {
          "title": "Advanced Technologies",
          "description":
          "Learn industry tools, frameworks, and best practices."
        },
        {
          "title": "Certifications",
          "description":
          "Earn relevant certifications to validate your skills."
        },
        {
          "title": "Interview Preparation",
          "description":
          "Practice technical and behavioral interview questions."
        },
        {
          "title": "Apply for Jobs",
          "description":
          "Build a portfolio and start applying to targeted roles."
        },
      ];

      isGenerating = false;
    });
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType =
        TextInputType.text,
  }) {
    return Padding(
      padding: const EdgeInsets.only(
        bottom: 16,
      ),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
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

  Widget buildRoadmapStep(
      int index,
      Map<String, String> step,
      ) {
    return Card(
      margin: const EdgeInsets.only(
        bottom: 12,
      ),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(
            "${index + 1}",
          ),
        ),
        title: Text(
          step["title"] ?? "",
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        subtitle: Padding(
          padding: const EdgeInsets.only(
            top: 8,
          ),
          child: Text(
            step["description"] ?? "",
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Career Path Generator",
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(
          16,
        ),
        child: Column(
          children: [

            buildTextField(
              label: "Target Career Role",
              controller:
              roleController,
            ),

            buildTextField(
              label: "Experience (Years)",
              controller:
              experienceController,
              keyboardType:
              TextInputType.number,
            ),

            const SizedBox(height: 10),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(
                  Icons.route,
                ),
                label: const Text(
                  "Generate Career Path",
                ),
                onPressed:
                isGenerating
                    ? null
                    : generateRoadmap,
              ),
            ),

            const SizedBox(height: 20),

            if (isGenerating)
              const CircularProgressIndicator(),

            if (roadmap.isNotEmpty)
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

                      Text(
                        "${roleController.text} Career Roadmap",
                        style:
                        const TextStyle(
                          fontSize: 20,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 20,
                      ),

                      ...List.generate(
                        roadmap.length,
                            (index) =>
                            buildRoadmapStep(
                              index,
                              roadmap[index],
                            ),
                      ),

                      const SizedBox(
                        height: 15,
                      ),

                      const Divider(),

                      const SizedBox(
                        height: 10,
                      ),

                      const Text(
                        "AI Recommendation",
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
                        "Focus on consistent learning, building strong projects, networking, and interview preparation to accelerate your growth as a ${roleController.text}.",
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}