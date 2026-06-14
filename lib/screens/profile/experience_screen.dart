import 'package:flutter/material.dart';

class ExperienceScreen extends StatefulWidget {
  const ExperienceScreen({super.key});

  @override
  State<ExperienceScreen> createState() =>
      _ExperienceScreenState();
}

class _ExperienceScreenState
    extends State<ExperienceScreen> {

  final TextEditingController companyController =
  TextEditingController();

  final TextEditingController jobTitleController =
  TextEditingController();

  final TextEditingController startDateController =
  TextEditingController();

  final TextEditingController endDateController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  final List<Map<String, String>> experiences =
  [];

  void addExperience() {
    if (companyController.text.trim().isEmpty ||
        jobTitleController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            "Company and Job Title are required",
          ),
        ),
      );
      return;
    }

    setState(() {
      experiences.add({
        "company": companyController.text,
        "jobTitle": jobTitleController.text,
        "startDate": startDateController.text,
        "endDate": endDateController.text,
        "description":
        descriptionController.text,
      });
    });

    companyController.clear();
    jobTitleController.clear();
    startDateController.clear();
    endDateController.clear();
    descriptionController.clear();
  }

  void deleteExperience(int index) {
    setState(() {
      experiences.removeAt(index);
    });
  }

  @override
  void dispose() {
    companyController.dispose();
    jobTitleController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    int maxLines = 1,
  }) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 12,
      ),
      child: TextField(
        controller: controller,
        maxLines: maxLines,
        decoration: InputDecoration(
          labelText: label,
          border:
          OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(
              12,
            ),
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
          "Work Experience",
        ),
      ),

      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [

            Expanded(
              child: ListView(
                children: [

                  Card(
                    child: Padding(
                      padding:
                      const EdgeInsets
                          .all(16),
                      child: Column(
                        children: [

                          buildTextField(
                            label:
                            "Company Name",
                            controller:
                            companyController,
                          ),

                          buildTextField(
                            label:
                            "Job Title",
                            controller:
                            jobTitleController,
                          ),

                          buildTextField(
                            label:
                            "Start Date",
                            controller:
                            startDateController,
                          ),

                          buildTextField(
                            label:
                            "End Date",
                            controller:
                            endDateController,
                          ),

                          buildTextField(
                            label:
                            "Description",
                            controller:
                            descriptionController,
                            maxLines: 4,
                          ),

                          SizedBox(
                            width:
                            double
                                .infinity,
                            child:
                            ElevatedButton.icon(
                              icon:
                              const Icon(
                                Icons.add,
                              ),
                              label:
                              const Text(
                                "Add Experience",
                              ),
                              onPressed:
                              addExperience,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  const Text(
                    "Experience History",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 10,
                  ),

                  if (experiences.isEmpty)
                    const Card(
                      child: Padding(
                        padding:
                        EdgeInsets.all(
                          20,
                        ),
                        child: Center(
                          child: Text(
                            "No experience added yet",
                          ),
                        ),
                      ),
                    ),

                  ...List.generate(
                    experiences.length,
                        (index) {

                      final exp =
                      experiences[
                      index];

                      return Card(
                        margin:
                        const EdgeInsets
                            .only(
                          bottom: 12,
                        ),
                        child: ListTile(
                          leading:
                          const CircleAvatar(
                            child: Icon(
                              Icons.work,
                            ),
                          ),
                          title: Text(
                            exp["jobTitle"] ??
                                "",
                          ),
                          subtitle: Column(
                            crossAxisAlignment:
                            CrossAxisAlignment
                                .start,
                            children: [

                              Text(
                                exp["company"] ??
                                    "",
                              ),

                              Text(
                                "${exp["startDate"]} - ${exp["endDate"]}",
                              ),
                            ],
                          ),
                          trailing:
                          IconButton(
                            icon:
                            const Icon(
                              Icons.delete,
                              color:
                              Colors.red,
                            ),
                            onPressed: () =>
                                deleteExperience(
                                  index,
                                ),
                          ),
                        ),
                      );
                    },
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  Card(
                    child: Padding(
                      padding:
                      const EdgeInsets
                          .all(16),
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: const [

                          Text(
                            "AI Resume Tip",
                            style:
                            TextStyle(
                              fontSize:
                              18,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),

                          SizedBox(
                            height: 10,
                          ),

                          Text(
                            "Use measurable achievements in your experience descriptions. Example: Increased app performance by 40% or reduced loading time by 2 seconds.",
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}