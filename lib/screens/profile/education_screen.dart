import 'package:flutter/material.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  final TextEditingController degreeController = TextEditingController();
  final TextEditingController institutionController = TextEditingController();
  final TextEditingController fieldController = TextEditingController();
  final TextEditingController startYearController = TextEditingController();
  final TextEditingController endYearController = TextEditingController();
  final TextEditingController gpaController = TextEditingController();

  final List<Map<String, String>> educationList = [];

  void addEducation() {
    if (degreeController.text.trim().isEmpty || institutionController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Degree and Institution are required")),
      );
      return;
    }

    setState(() {
      educationList.add({
        'degree': degreeController.text,
        'institution': institutionController.text,
        'field': fieldController.text,
        'startYear': startYearController.text,
        'endYear': endYearController.text,
        'gpa': gpaController.text,
      });
      degreeController.clear();
      institutionController.clear();
      fieldController.clear();
      startYearController.clear();
      endYearController.clear();
      gpaController.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Education")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(controller: degreeController, decoration: const InputDecoration(labelText: "Degree")),
            TextField(controller: institutionController, decoration: const InputDecoration(labelText: "Institution")),
            TextField(controller: fieldController, decoration: const InputDecoration(labelText: "Field of Study")),
            Row(
              children: [
                Expanded(child: TextField(controller: startYearController, decoration: const InputDecoration(labelText: "Start Year"))),
                const SizedBox(width: 10),
                Expanded(child: TextField(controller: endYearController, decoration: const InputDecoration(labelText: "End Year"))),
              ],
            ),
            TextField(controller: gpaController, decoration: const InputDecoration(labelText: "GPA")),
            const SizedBox(height: 20),
            ElevatedButton(onPressed: addEducation, child: const Text("Add Education")),
            const Divider(height: 40),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: educationList.length,
              itemBuilder: (context, index) {
                final edu = educationList[index];
                return ListTile(
                  title: Text(edu['degree']!),
                  subtitle: Text("${edu['institution']} (${edu['startYear']} - ${edu['endYear']})"),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete),
                    onPressed: () => setState(() => educationList.removeAt(index)),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
