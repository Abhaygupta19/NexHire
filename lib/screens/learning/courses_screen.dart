import 'package:flutter/material.dart';
import '../../config/routes/app_routes.dart';

class CoursesScreen extends StatefulWidget {
  const CoursesScreen({super.key});

  @override
  State<CoursesScreen> createState() => _CoursesScreenState();
}

class _CoursesScreenState extends State<CoursesScreen> {
  final TextEditingController searchController = TextEditingController();

  final List<Map<String, dynamic>> allCourses = [
    {
      "title": "Flutter Development Masterclass",
      "provider": "Udemy",
      "duration": "40 Hours",
      "level": "Beginner",
      "rating": 4.8,
      "students": "120K",
      "description": "Complete Flutter app development course.",
    },
    {
      "title": "Complete AI Engineering",
      "provider": "Coursera",
      "duration": "60 Hours",
      "level": "Intermediate",
      "rating": 4.9,
      "students": "80K",
      "description": "Learn Machine Learning, AI, and LLMs.",
    },
    {
      "title": "System Design Fundamentals",
      "provider": "Educative",
      "duration": "25 Hours",
      "level": "Advanced",
      "rating": 4.7,
      "students": "50K",
      "description": "Master scalable system design concepts.",
    },
    {
      "title": "Data Structures & Algorithms",
      "provider": "LeetCode",
      "duration": "35 Hours",
      "level": "Intermediate",
      "rating": 4.8,
      "students": "150K",
      "description": "Prepare for coding interviews.",
    },
  ];

  List<Map<String, dynamic>> filteredCourses = [];

  @override
  void initState() {
    super.initState();
    filteredCourses = allCourses;
  }

  void searchCourses(String query) {
    setState(() {
      filteredCourses = allCourses.where((course) {
        return course["title"].toString().toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  Widget buildCourseCard(Map<String, dynamic> course) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {
          Navigator.pushNamed(context, AppRoutes.courseDetails, arguments: course);
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(course["title"], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text(course["provider"]),
              const SizedBox(height: 8),
              Row(
                children: [
                  const Icon(Icons.timer, size: 18),
                  const SizedBox(width: 4),
                  Text(course["duration"]),
                  const Spacer(),
                  const Icon(Icons.star, color: Colors.orange, size: 18),
                  Text(course["rating"].toString()),
                ],
              ),
              const SizedBox(height: 8),
              Chip(label: Text(course["level"])),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Courses")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: searchCourses,
              decoration: InputDecoration(
                hintText: "Search courses...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: filteredCourses.isEmpty
                  ? const Center(child: Text("No courses found"))
                  : ListView.builder(
                      itemCount: filteredCourses.length,
                      itemBuilder: (context, index) {
                        return buildCourseCard(filteredCourses[index]);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
