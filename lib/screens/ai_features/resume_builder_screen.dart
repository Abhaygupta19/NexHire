import 'package:flutter/material.dart';

class ResumeBuilderScreen extends StatefulWidget {
  const ResumeBuilderScreen({super.key});

  @override
  State<ResumeBuilderScreen> createState() =>
      _ResumeBuilderScreenState();
}

class _ResumeBuilderScreenState
    extends State<ResumeBuilderScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController =
  TextEditingController();

  final emailController =
  TextEditingController();

  final phoneController =
  TextEditingController();

  final summaryController =
  TextEditingController();

  final skillsController =
  TextEditingController();

  final educationController =
  TextEditingController();

  final experienceController =
  TextEditingController();

  bool showPreview = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    summaryController.dispose();
    skillsController.dispose();
    educationController.dispose();
    experienceController.dispose();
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
        bottom: 16,
      ),
      child: TextFormField(
        controller: controller,
        maxLines: maxLines,
        validator: (value) {
          if (value == null ||
              value.trim().isEmpty) {
            return "$label is required";
          }
          return null;
        },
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

  void generateResume() {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    setState(() {
      showPreview = true;
    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Resume Builder",
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              buildTextField(
                label: "Full Name",
                controller:
                nameController,
              ),

              buildTextField(
                label: "Email",
                controller:
                emailController,
              ),

              buildTextField(
                label: "Phone Number",
                controller:
                phoneController,
              ),

              buildTextField(
                label:
                "Professional Summary",
                controller:
                summaryController,
                maxLines: 4,
              ),

              buildTextField(
                label:
                "Skills (comma separated)",
                controller:
                skillsController,
                maxLines: 3,
              ),

              buildTextField(
                label: "Education",
                controller:
                educationController,
                maxLines: 4,
              ),

              buildTextField(
                label: "Experience",
                controller:
                experienceController,
                maxLines: 5,
              ),

              const SizedBox(
                height: 20,
              ),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed:
                  generateResume,
                  child: const Text(
                    "Generate Resume",
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              if (showPreview)
                Card(
                  elevation: 3,
                  child: Padding(
                    padding:
                    const EdgeInsets
                        .all(20),
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [

                        Center(
                          child: Text(
                            nameController
                                .text,
                            style:
                            const TextStyle(
                              fontSize:
                              24,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                        ),

                        const SizedBox(
                          height: 10,
                        ),

                        Center(
                          child: Text(
                            "${emailController.text} | ${phoneController.text}",
                          ),
                        ),

                        const Divider(
                          height: 30,
                        ),

                        const Text(
                          "Professional Summary",
                          style:
                          TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        Text(
                          summaryController
                              .text,
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        const Text(
                          "Skills",
                          style:
                          TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        Text(
                          skillsController
                              .text,
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        const Text(
                          "Education",
                          style:
                          TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        Text(
                          educationController
                              .text,
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        const Text(
                          "Experience",
                          style:
                          TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 8,
                        ),

                        Text(
                          experienceController
                              .text,
                        ),

                        const SizedBox(
                          height: 30,
                        ),

                        SizedBox(
                          width:
                          double.infinity,
                          child:
                          ElevatedButton.icon(
                            icon:
                            const Icon(
                              Icons.picture_as_pdf,
                            ),
                            label:
                            const Text(
                              "Export PDF",
                            ),
                            onPressed:
                                () {
                              ScaffoldMessenger.of(
                                  context)
                                  .showSnackBar(
                                const SnackBar(
                                  content:
                                  Text(
                                    "PDF export integration pending",
                                  ),
                                ),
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
      ),
    );
  }
}