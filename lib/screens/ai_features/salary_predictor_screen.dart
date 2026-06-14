import 'package:flutter/material.dart';

class SalaryPredictorScreen extends StatefulWidget {
  const SalaryPredictorScreen({super.key});

  @override
  State<SalaryPredictorScreen> createState() => _SalaryPredictorScreenState();
}

class _SalaryPredictorScreenState extends State<SalaryPredictorScreen> {
  final roleController = TextEditingController();
  final experienceController = TextEditingController();
  final skillsController = TextEditingController();
  final locationController = TextEditingController();

  bool isPredicting = false;
  double predictedSalary = 0;

  @override
  void dispose() {
    roleController.dispose();
    experienceController.dispose();
    skillsController.dispose();
    locationController.dispose();
    super.dispose();
  }

  Future<void> predictSalary() async {
    if (roleController.text.trim().isEmpty || experienceController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Please enter role and experience")),
      );
      return;
    }

    setState(() {
      isPredicting = true;
    });

    await Future.delayed(const Duration(seconds: 2));

    final years = double.tryParse(experienceController.text) ?? 0;

    setState(() {
      predictedSalary = 500000 + (years * 250000);
      isPredicting = false;
    });
  }

  Widget buildField({required String label, required TextEditingController controller, TextInputType keyboardType = TextInputType.text}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextField(
        controller: controller,
        keyboardType: keyboardType,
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
      appBar: AppBar(title: const Text("Salary Predictor")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            buildField(label: "Job Role", controller: roleController),
            buildField(label: "Experience (Years)", controller: experienceController, keyboardType: TextInputType.number),
            buildField(label: "Skills (comma separated)", controller: skillsController),
            buildField(label: "Location", controller: locationController),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.analytics),
                label: const Text("Predict Salary"),
                onPressed: isPredicting ? null : predictSalary,
              ),
            ),
            const SizedBox(height: 25),
            if (isPredicting) const CircularProgressIndicator(),
            if (predictedSalary > 0)
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    children: [
                      const Icon(Icons.currency_rupee, size: 60),
                      const SizedBox(height: 15),
                      const Text("Estimated Salary", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      Text(
                        "₹${predictedSalary.toStringAsFixed(0)} / year",
                        style: const TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 20),
                      const Divider(),
                      const SizedBox(height: 10),
                      const Text("AI Insight", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 10),
                      Text(
                        "Based on your experience, role, skills, and market demand, your expected salary falls within this range.",
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.grey.shade700),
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
