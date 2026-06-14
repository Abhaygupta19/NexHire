import 'package:flutter/material.dart';

class ResumeAnalyzerScreen extends StatefulWidget {
  const ResumeAnalyzerScreen({super.key});

  @override
  State<ResumeAnalyzerScreen> createState() => _ResumeAnalyzerScreenState();
}

class _ResumeAnalyzerScreenState extends State<ResumeAnalyzerScreen> {
  bool isAnalyzing = false;
  int resumeScore = 0;
  List<String> strengths = [];
  List<String> improvements = [];

  Future<void> analyzeResume() async {
    setState(() {
      isAnalyzing = true;
    });

    // Simulate AI processing
    await Future.delayed(const Duration(seconds: 2));

    setState(() {
      resumeScore = 85;
      strengths = [
        "Strong technical skills",
        "Well-structured resume",
        "Good project descriptions",
        "Relevant work experience",
      ];
      improvements = [
        "Add more measurable achievements",
        "Include GitHub profile",
        "Improve summary section",
        "Add certifications",
      ];
      isAnalyzing = false;
    });
  }

  Widget buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
    );
  }

  Widget buildBulletList(List<String> items, Color color) {
    return Column(
      children: items.map((item) {
        return ListTile(
          leading: Icon(Icons.check_circle, color: color),
          title: Text(item),
        );
      }).toList(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Resume Analyzer")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 3,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    const Icon(Icons.description, size: 70),
                    const SizedBox(height: 10),
                    const Text("Upload Resume", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 20),
                    ElevatedButton.icon(
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text("Resume picker integration pending")),
                        );
                      },
                      icon: const Icon(Icons.upload_file),
                      label: const Text("Choose Resume"),
                    ),
                    const SizedBox(height: 20),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: isAnalyzing ? null : analyzeResume,
                        child: const Text("Analyze Resume"),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            if (isAnalyzing) const Center(child: CircularProgressIndicator()),
            if (resumeScore > 0) ...[
              Card(
                elevation: 3,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const Text("Resume Score", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 20),
                      SizedBox(
                        height: 120,
                        width: 120,
                        child: CircularProgressIndicator(value: resumeScore / 100, strokeWidth: 10),
                      ),
                      const SizedBox(height: 15),
                      Text("$resumeScore/100", style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              buildSectionTitle("Strengths"),
              const SizedBox(height: 10),
              buildBulletList(strengths, Colors.green),
              const SizedBox(height: 20),
              buildSectionTitle("Improvements"),
              const SizedBox(height: 10),
              buildBulletList(improvements, Colors.orange),
              const SizedBox(height: 20),
              const Card(
                child: Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("AI Recommendation", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      SizedBox(height: 10),
                      Text("Your resume is above average and suitable for most software engineering positions."),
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
