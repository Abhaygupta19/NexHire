import 'package:flutter/material.dart';

class CoverLetterGeneratorScreen extends StatefulWidget {
  const CoverLetterGeneratorScreen({super.key});

  @override
  State<CoverLetterGeneratorScreen> createState() => _CoverLetterGeneratorScreenState();
}

class _CoverLetterGeneratorScreenState extends State<CoverLetterGeneratorScreen> {
  final companyController = TextEditingController();
  final positionController = TextEditingController();
  final skillsController = TextEditingController();
  final experienceController = TextEditingController();
  final achievementsController = TextEditingController();

  bool isGenerating = false;
  String generatedLetter = '';

  @override
  void dispose() {
    companyController.dispose();
    positionController.dispose();
    skillsController.dispose();
    experienceController.dispose();
    achievementsController.dispose();
    super.dispose();
  }

  Future<void> generateCoverLetter() async {
    if (companyController.text.isEmpty || positionController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please fill required fields")),
      );
      return;
    }

    setState(() {
      isGenerating = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      generatedLetter = '''
Dear Hiring Manager,

I am excited to apply for the ${positionController.text} position at ${companyController.text}.

With ${experienceController.text.isEmpty ? "relevant" : experienceController.text} experience and strong expertise in ${skillsController.text.isEmpty ? "software development" : skillsController.text}, I am confident in my ability to contribute effectively to your team.

My key achievements include:
${achievementsController.text.isEmpty ? "Successfully delivered multiple high-impact projects." : achievementsController.text}

I am passionate about continuous learning, problem-solving, and building innovative solutions. I would welcome the opportunity to contribute my skills and enthusiasm to ${companyController.text}.

Thank you for your time and consideration. I look forward to discussing how I can add value to your organization.

Sincerely,

[Your Name]
''';
      isGenerating = false;
    });
  }

  Widget buildField({required String label, required TextEditingController controller, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cover Letter Generator")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildField(label: "Company Name *", controller: companyController),
            buildField(label: "Job Position *", controller: positionController),
            buildField(label: "Skills (comma separated)", controller: skillsController, maxLines: 3),
            buildField(label: "Experience Summary", controller: experienceController, maxLines: 3),
            buildField(label: "Achievements", controller: achievementsController, maxLines: 4),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.auto_awesome),
                label: const Text("Generate Cover Letter"),
                onPressed: isGenerating ? null : generateCoverLetter,
              ),
            ),
            const SizedBox(height: 20),
            if (isGenerating) const Center(child: CircularProgressIndicator()),
            if (generatedLetter.isNotEmpty)
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.description),
                          SizedBox(width: 8),
                          Text("Generated Cover Letter", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const Divider(),
                      SelectableText(generatedLetter, style: const TextStyle(height: 1.5)),
                      const SizedBox(height: 20),
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.copy),
                          label: const Text("Copy"),
                          onPressed: () {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text("Copied successfully")),
                            );
                          },
                        ),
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
