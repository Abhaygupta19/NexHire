import 'package:flutter/material.dart';

class CourseDetailsScreen extends StatelessWidget {
  const CourseDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final course = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (course == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Details")),
        body: const Center(child: Text("Course not found")),
      );
    }

    final List<String> curriculum = [
      "Introduction", "Fundamentals", "Project Setup", "Core Concepts",
      "State Management", "API Integration", "Authentication", "Advanced Features",
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Course Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(course["title"] ?? "Course Title", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    Text(course["description"] ?? "No description available."),
                    const SizedBox(height: 15),
                    Row(
                      children: [
                        const Icon(Icons.school),
                        const SizedBox(width: 8),
                        Text(course["provider"] ?? "Provider"),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        const Icon(Icons.star, color: Colors.orange),
                        const SizedBox(width: 8),
                        Text("${course["rating"] ?? 0.0}"),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text("Curriculum", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            Card(
              child: Column(
                children: curriculum.asMap().entries.map((entry) => ListTile(
                          leading: CircleAvatar(child: Text("${entry.key + 1}")),
                          title: Text(entry.value),
                        )).toList(),
              ),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text("Enroll Now"),
                onPressed: () {},
              ),
            ),
          ],
        ),
      ),
    );
  }
}
