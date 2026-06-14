import 'package:flutter/material.dart';

import '../../config/routes/app_routes.dart';

class RecommendedJobsScreen extends StatelessWidget {
  const RecommendedJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> recommendedJobs = [
      {
        "title": "Senior Flutter Developer",
        "company": "Google",
        "location": "Remote",
        "salary": "₹18 LPA",
        "matchScore": 95,
      },
      {
        "title": "AI Engineer",
        "company": "OpenAI",
        "location": "Hybrid",
        "salary": "₹22 LPA",
        "matchScore": 92,
      },
      {
        "title": "Mobile App Developer",
        "company": "Microsoft",
        "location": "Bangalore",
        "salary": "₹16 LPA",
        "matchScore": 89,
      },
      {
        "title": "Software Engineer",
        "company": "Amazon",
        "location": "Remote",
        "salary": "₹20 LPA",
        "matchScore": 86,
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "AI Recommended Jobs",
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: recommendedJobs.length,
        itemBuilder: (context, index) {
          final job = recommendedJobs[index];

          return Card(
            margin: const EdgeInsets.only(
              bottom: 16,
            ),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [

                      CircleAvatar(
                        radius: 24,
                        child: Text(
                          job["company"][0],
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [
                            Text(
                              job["title"],
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                            Text(
                              job["company"],
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 18,
                      ),
                      const SizedBox(width: 5),
                      Text(job["location"]),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Row(
                    children: [
                      const Icon(
                        Icons.currency_rupee,
                        size: 18,
                      ),
                      const SizedBox(width: 5),
                      Text(job["salary"]),
                    ],
                  ),

                  const SizedBox(height: 15),

                  Row(
                    children: [

                      Expanded(
                        child: LinearProgressIndicator(
                          value:
                          job["matchScore"] / 100,
                          minHeight: 8,
                          borderRadius:
                          BorderRadius.circular(
                            10,
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      Text(
                        "${job["matchScore"]}%",
                        style: const TextStyle(
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "AI Match Score",
                    style: TextStyle(
                      color: Colors.grey.shade600,
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    children: [

                      Expanded(
                        child: OutlinedButton.icon(
                          icon: const Icon(
                            Icons.bookmark_border,
                          ),
                          label: const Text(
                            "Save",
                          ),
                          onPressed: () {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Job saved successfully",
                                ),
                              ),
                            );
                          },
                        ),
                      ),

                      const SizedBox(width: 12),

                      Expanded(
                        child: ElevatedButton.icon(
                          icon: const Icon(
                            Icons.arrow_forward,
                          ),
                          label: const Text(
                            "View",
                          ),
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes.jobDetails,
                              arguments: job,
                            );
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}