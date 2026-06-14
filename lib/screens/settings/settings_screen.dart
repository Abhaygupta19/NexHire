import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() =>
      _SettingsScreenState();
}

class _SettingsScreenState
    extends State<SettingsScreen> {

  bool darkMode = false;
  bool pushNotifications = true;
  bool emailNotifications = true;
  bool jobAlerts = true;

  String selectedLanguage = "English";

  final List<String> languages = [
    "English",
    "Hindi",
    "Spanish",
    "French",
  ];

  void showLogoutDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Logout"),
          content: const Text(
            "Are you sure you want to logout?",
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content:
                    Text("Logged out"),
                  ),
                );
              },
              child: const Text("Logout"),
            ),
          ],
        );
      },
    );
  }

  void showDeleteAccountDialog() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title:
          const Text("Delete Account"),
          content: const Text(
            "This action cannot be undone.",
          ),
          actions: [

            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),

            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                ScaffoldMessenger.of(context)
                    .showSnackBar(
                  const SnackBar(
                    content: Text(
                      "Account deletion requested",
                    ),
                  ),
                );
              },
              child: const Text("Delete"),
            ),
          ],
        );
      },
    );
  }

  Widget sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
      ),

      body: ListView(
        padding:
        const EdgeInsets.all(16),
        children: [

          sectionTitle("Appearance"),

          Card(
            child: SwitchListTile(
              title:
              const Text("Dark Mode"),
              subtitle: const Text(
                "Enable dark theme",
              ),
              value: darkMode,
              onChanged: (value) {
                setState(() {
                  darkMode = value;
                });
              },
            ),
          ),

          const SizedBox(height: 15),

          sectionTitle("Language"),

          Card(
            child: ListTile(
              leading: const Icon(
                Icons.language,
              ),
              title:
              const Text("Language"),
              trailing:
              DropdownButton<String>(
                value: selectedLanguage,
                underline:
                const SizedBox(),
                items: languages
                    .map(
                      (language) =>
                      DropdownMenuItem(
                        value: language,
                        child: Text(
                          language,
                        ),
                      ),
                )
                    .toList(),
                onChanged: (value) {
                  if (value == null) {
                    return;
                  }

                  setState(() {
                    selectedLanguage =
                        value;
                  });
                },
              ),
            ),
          ),

          const SizedBox(height: 15),

          sectionTitle("Notifications"),

          Card(
            child: Column(
              children: [

                SwitchListTile(
                  title: const Text(
                    "Push Notifications",
                  ),
                  value:
                  pushNotifications,
                  onChanged: (value) {
                    setState(() {
                      pushNotifications =
                          value;
                    });
                  },
                ),

                SwitchListTile(
                  title: const Text(
                    "Email Notifications",
                  ),
                  value:
                  emailNotifications,
                  onChanged: (value) {
                    setState(() {
                      emailNotifications =
                          value;
                    });
                  },
                ),

                SwitchListTile(
                  title: const Text(
                    "Job Alerts",
                  ),
                  value: jobAlerts,
                  onChanged: (value) {
                    setState(() {
                      jobAlerts = value;
                    });
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          sectionTitle("Account"),

          Card(
            child: Column(
              children: [

                ListTile(
                  leading: const Icon(
                    Icons.person,
                  ),
                  title: const Text(
                    "Account Settings",
                  ),
                  trailing: const Icon(
                    Icons.chevron_right,
                  ),
                  onTap: () {},
                ),

                const Divider(
                  height: 1,
                ),

                ListTile(
                  leading: const Icon(
                    Icons.logout,
                  ),
                  title: const Text(
                    "Logout",
                  ),
                  onTap:
                  showLogoutDialog,
                ),

                const Divider(
                  height: 1,
                ),

                ListTile(
                  leading: const Icon(
                    Icons.delete,
                    color: Colors.red,
                  ),
                  title: const Text(
                    "Delete Account",
                    style: TextStyle(
                      color: Colors.red,
                    ),
                  ),
                  onTap:
                  showDeleteAccountDialog,
                ),
              ],
            ),
          ),

          const SizedBox(height: 15),

          sectionTitle("About"),

          Card(
            child: Column(
              children: const [

                ListTile(
                  leading: Icon(
                    Icons.info,
                  ),
                  title:
                  Text("App Version"),
                  subtitle:
                  Text("1.0.0"),
                ),

                Divider(
                  height: 1,
                ),

                ListTile(
                  leading: Icon(
                    Icons.smart_toy,
                  ),
                  title:
                  Text("AI Job Finder"),
                  subtitle: Text(
                    "Find jobs, build resumes, prepare for interviews, and accelerate your career using AI.",
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 20),
        ],
      ),
    );
  }
}