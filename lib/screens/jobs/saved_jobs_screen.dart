import 'package:flutter/material.dart';

import '../../config/routes/app_routes.dart';

class SavedJobsScreen extends StatefulWidget {
  const SavedJobsScreen({super.key});

  @override
  State<SavedJobsScreen> createState() =>
      _SavedJobsScreenState();
}

class _SavedJobsScreenState
    extends State<SavedJobsScreen> {

  final List<Map<String, dynamic>>
  savedJobs = [
    {
      "title": "Flutter Developer",
      "company": "Google",
      "location": "Remote",
      "salary": "₹12 LPA",
    },
    {
      "title": "AI Engineer",
      "company": "OpenAI",
      "location": "Hybrid",
      "salary": "₹18 LPA",
    },
    {
      "title": "Backend Developer",
      "company": "Microsoft",
      "location": "Bangalore",
      "salary": "₹15 LPA",
    },
  ];

  void removeJob(int index) {
    setState(() {
      savedJobs.removeAt(index);
    });

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          'Job removed from saved jobs',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Saved Jobs',
        ),
      ),
      body: savedJobs.isEmpty
          ? const Center(
        child: Text(
          'No Saved Jobs',
          style: TextStyle(
            fontSize: 18,
          ),
        ),
      )
          : ListView.builder(
        padding:
        const EdgeInsets.all(
          16,
        ),
        itemCount:
        savedJobs.length,
        itemBuilder:
            (context, index) {
          final job =
          savedJobs[index];

          return Card(
            margin:
            const EdgeInsets
                .only(
              bottom: 12,
            ),
            child: ListTile(
              leading:
              CircleAvatar(
                child: Text(
                  job["company"]
                  [0],
                ),
              ),

              title: Text(
                job["title"],
              ),

              subtitle: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [
                  Text(
                    job["company"],
                  ),
                  Text(
                    job["location"],
                  ),
                  Text(
                    job["salary"],
                  ),
                ],
              ),

              trailing:
              PopupMenuButton(
                itemBuilder:
                    (context) => [
                  const PopupMenuItem(
                    value: 'view',
                    child: Text(
                      'View',
                    ),
                  ),
                  const PopupMenuItem(
                    value:
                    'remove',
                    child: Text(
                      'Remove',
                    ),
                  ),
                ],
                onSelected:
                    (value) {
                  if (value ==
                      'view') {
                    Navigator
                        .pushNamed(
                      context,
                      AppRoutes
                          .jobDetails,
                      arguments:
                      job,
                    );
                  }

                  if (value ==
                      'remove') {
                    removeJob(
                      index,
                    );
                  }
                },
              ),

              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRoutes
                      .jobDetails,
                  arguments: job,
                );
              },
            ),
          );
        },
      ),
    );
  }
}