import 'package:flutter/material.dart';

import '../../config/routes/app_routes.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final List<String> skills = [
      "Flutter",
      "Dart",
      "Firebase",
      "REST API",
      "Git",
      "Problem Solving",
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Profile",
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [

            Card(
              elevation: 4,
              child: Padding(
                padding:
                const EdgeInsets.all(20),
                child: Column(
                  children: [

                    const CircleAvatar(
                      radius: 50,
                      child: Icon(
                        Icons.person,
                        size: 50,
                      ),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    const Text(
                      "Aryan Shukla",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 5,
                    ),

                    const Text(
                      "Flutter Developer",
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    const Text(
                      "Passionate mobile app developer focused on Flutter, AI, and scalable application development.",
                      textAlign:
                      TextAlign.center,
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
                          Icons.edit,
                        ),
                        label:
                        const Text(
                          "Edit Profile",
                        ),
                        onPressed: () {
                          Navigator.pushNamed(
                            context,
                            AppRoutes
                                .editProfile,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Row(
              children: [

                Expanded(
                  child: _statCard(
                    "Applied",
                    "28",
                    Icons.work,
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                Expanded(
                  child: _statCard(
                    "Saved",
                    "15",
                    Icons.bookmark,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 10,
            ),

            Row(
              children: [

                Expanded(
                  child: _statCard(
                    "Courses",
                    "12",
                    Icons.school,
                  ),
                ),

                const SizedBox(
                  width: 10,
                ),

                Expanded(
                  child: _statCard(
                    "Certificates",
                    "6",
                    Icons.workspace_premium,
                  ),
                ),
              ],
            ),

            const SizedBox(
              height: 20,
            ),

            Card(
              child: Padding(
                padding:
                const EdgeInsets.all(
                  16,
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment
                      .start,
                  children: [

                    const Text(
                      "Skills",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 12,
                    ),

                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: skills
                          .map(
                            (skill) => Chip(
                          label: Text(
                            skill,
                          ),
                        ),
                      )
                          .toList(),
                    ),

                    const SizedBox(
                      height: 15,
                    ),

                    OutlinedButton(
                      onPressed: () {
                        Navigator.pushNamed(
                          context,
                          AppRoutes.skills,
                        );
                      },
                      child: const Text(
                        "Manage Skills",
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            Card(
              child: Column(
                children: [

                  ListTile(
                    leading: const Icon(
                      Icons.work_history,
                    ),
                    title: const Text(
                      "Experience",
                    ),
                    trailing:
                    const Icon(
                      Icons
                          .arrow_forward_ios,
                      size: 18,
                    ),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes
                            .experience,
                      );
                    },
                  ),

                  const Divider(
                    height: 1,
                  ),

                  ListTile(
                    leading: const Icon(
                      Icons.school,
                    ),
                    title: const Text(
                      "Education",
                    ),
                    trailing:
                    const Icon(
                      Icons
                          .arrow_forward_ios,
                      size: 18,
                    ),
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AppRoutes
                            .education,
                      );
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _statCard(
      String title,
      String value,
      IconData icon,
      ) {
    return Card(
      child: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [

            Icon(icon),

            const SizedBox(
              height: 10,
            ),

            Text(
              value,
              style: const TextStyle(
                fontSize: 22,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            Text(title),
          ],
        ),
      ),
    );
  }
}