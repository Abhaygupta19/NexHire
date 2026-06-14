import 'package:flutter/material.dart';

class CertificationsScreen extends StatefulWidget {
  const CertificationsScreen({super.key});

  @override
  State<CertificationsScreen> createState() => _CertificationsScreenState();
}

class _CertificationsScreenState extends State<CertificationsScreen> {
  final TextEditingController searchController = TextEditingController();

  List<Map<String, dynamic>> certifications = [
    {
      "title": "Google Associate Android Developer",
      "provider": "Google",
      "level": "Intermediate",
      "duration": "2 Months",
      "category": "Mobile Development",
      "saved": false,
    },
    {
      "title": "AWS Certified Cloud Practitioner",
      "provider": "AWS",
      "level": "Beginner",
      "duration": "3 Months",
      "category": "Cloud Computing",
      "saved": false,
    },
    {
      "title": "Microsoft Azure Fundamentals",
      "provider": "Microsoft",
      "level": "Beginner",
      "duration": "2 Months",
      "category": "Cloud Computing",
      "saved": false,
    },
    {
      "title": "TensorFlow Developer Certificate",
      "provider": "Google",
      "level": "Advanced",
      "duration": "4 Months",
      "category": "Artificial Intelligence",
      "saved": false,
    },
    {
      "title": "Meta Flutter Developer",
      "provider": "Meta",
      "level": "Intermediate",
      "duration": "3 Months",
      "category": "Flutter",
      "saved": false,
    },
  ];

  List<Map<String, dynamic>> filteredCertifications = [];

  @override
  void initState() {
    super.initState();
    filteredCertifications = List.from(certifications);
  }

  void searchCertification(String query) {
    setState(() {
      filteredCertifications = certifications.where((cert) {
        return cert["title"].toString().toLowerCase().contains(query.toLowerCase()) ||
            cert["provider"].toString().toLowerCase().contains(query.toLowerCase());
      }).toList();
    });
  }

  void toggleSave(int index) {
    setState(() {
      filteredCertifications[index]["saved"] = !filteredCertifications[index]["saved"];
    });
  }

  void showCertificationDetails(Map<String, dynamic> cert) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(cert["title"], style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text("Provider: ${cert["provider"]}"),
              Text("Level: ${cert["level"]}"),
              Text("Duration: ${cert["duration"]}"),
              Text("Category: ${cert["category"]}"),
              const SizedBox(height: 20),
              const Text("This certification can improve your resume, validate your skills, and increase job opportunities in the related domain."),
            ],
          ),
        );
      },
    );
  }

  Widget certificationCard(Map<String, dynamic> cert, int index) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(child: Text(cert["provider"][0])),
        title: Text(cert["title"]),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(cert["provider"]),
            Text(cert["category"]),
          ],
        ),
        trailing: IconButton(
          icon: Icon(cert["saved"] ? Icons.bookmark : Icons.bookmark_border),
          onPressed: () => toggleSave(index),
        ),
        onTap: () => showCertificationDetails(cert),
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
      appBar: AppBar(title: const Text("Certifications")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onChanged: searchCertification,
              decoration: InputDecoration(
                hintText: "Search certifications...",
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              color: Colors.blue.shade50,
              child: const Padding(
                padding: EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(Icons.auto_awesome),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text("AI Recommendation: Flutter, Cloud, and AI certifications are currently highly valued by employers."),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: filteredCertifications.isEmpty
                  ? const Center(child: Text("No certifications found"))
                  : ListView.builder(
                      itemCount: filteredCertifications.length,
                      itemBuilder: (context, index) {
                        return certificationCard(filteredCertifications[index], index);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
