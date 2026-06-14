import 'package:flutter/material.dart';

class EditProfileScreen extends StatefulWidget {
  const EditProfileScreen({super.key});

  @override
  State<EditProfileScreen> createState() =>
      _EditProfileScreenState();
}

class _EditProfileScreenState
    extends State<EditProfileScreen> {

  final _formKey = GlobalKey<FormState>();

  final TextEditingController nameController =
  TextEditingController(text: "Aryan Shukla");

  final TextEditingController emailController =
  TextEditingController(
    text: "aryan@example.com",
  );

  final TextEditingController phoneController =
  TextEditingController();

  final TextEditingController locationController =
  TextEditingController();

  final TextEditingController bioController =
  TextEditingController();

  final TextEditingController portfolioController =
  TextEditingController();

  final TextEditingController linkedinController =
  TextEditingController();

  final TextEditingController githubController =
  TextEditingController();

  final TextEditingController resumeController =
  TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    locationController.dispose();
    bioController.dispose();
    portfolioController.dispose();
    linkedinController.dispose();
    githubController.dispose();
    resumeController.dispose();
    super.dispose();
  }

  Widget buildTextField({
    required String label,
    required TextEditingController controller,
    TextInputType keyboardType =
        TextInputType.text,
    int maxLines = 1,
  }) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 16,
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        maxLines: maxLines,
        validator: (value) {
          if (label == "Full Name" &&
              (value == null ||
                  value.isEmpty)) {
            return "Please enter name";
          }

          if (label == "Email" &&
              (value == null ||
                  value.isEmpty)) {
            return "Please enter email";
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

  void saveProfile() {
    if (!_formKey.currentState!
        .validate()) {
      return;
    }

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Profile updated successfully",
        ),
      ),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Edit Profile",
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [

              Stack(
                children: [

                  const CircleAvatar(
                    radius: 55,
                    child: Icon(
                      Icons.person,
                      size: 55,
                    ),
                  ),

                  Positioned(
                    bottom: 0,
                    right: 0,
                    child: CircleAvatar(
                      radius: 18,
                      child: IconButton(
                        padding:
                        EdgeInsets.zero,
                        icon: const Icon(
                          Icons.camera_alt,
                          size: 18,
                        ),
                        onPressed: () {
                          ScaffoldMessenger.of(
                              context)
                              .showSnackBar(
                            const SnackBar(
                              content: Text(
                                "Image picker integration coming soon",
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 25,
              ),

              buildTextField(
                label: "Full Name",
                controller:
                nameController,
              ),

              buildTextField(
                label: "Email",
                controller:
                emailController,
                keyboardType:
                TextInputType
                    .emailAddress,
              ),

              buildTextField(
                label: "Phone",
                controller:
                phoneController,
                keyboardType:
                TextInputType.phone,
              ),

              buildTextField(
                label: "Location",
                controller:
                locationController,
              ),

              buildTextField(
                label: "Bio",
                controller:
                bioController,
                maxLines: 4,
              ),

              buildTextField(
                label: "Portfolio URL",
                controller:
                portfolioController,
              ),

              buildTextField(
                label: "LinkedIn URL",
                controller:
                linkedinController,
              ),

              buildTextField(
                label: "GitHub URL",
                controller:
                githubController,
              ),

              buildTextField(
                label: "Resume URL",
                controller:
                resumeController,
              ),

              const SizedBox(
                height: 20,
              ),

              SizedBox(
                width:
                double.infinity,
                child:
                ElevatedButton.icon(
                  icon: const Icon(
                    Icons.save,
                  ),
                  label: const Text(
                    "Save Changes",
                  ),
                  onPressed:
                  saveProfile,
                ),
              ),

              const SizedBox(
                height: 20,
              ),
            ],
          ),
        ),
      ),
    );
  }
}