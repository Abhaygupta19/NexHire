import 'package:flutter/material.dart';

import '../../config/routes/app_routes.dart';

class TrendingJobsScreen extends StatelessWidget {
  const TrendingJobsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> trendingJobs = [
      {
        "title": "AI Engineer",
        "company": "OpenAI",
        "location": "Remote",
        "salary": "₹25 LPA",
        "trend": "+45%",
      },
      {
        "title": "Flutter Developer",
        "company": "Google",
        "location": "Hybrid",
        "salary": "₹18 LPA",
        "trend": "+38%",
      },
      {
        "title": "Data Scientist",
        "company": "Amazon",
        "location": "Remote",
        "salary": "₹22 LPA",
        "trend": "+41%",
      },
      {
        "title": "Cloud Engineer",
        "company": "Microsoft",
        "location": "Bangalore",
        "salary": "₹20 LPA",
        "trend": "+35%",
      },
      {
        "title": "Cyber Security Analyst",
        "company": "IBM",
        "location": "Remote",
        "salary": "₹19 LPA",
        "trend": "+30%",
      },
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Trending Jobs",
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: trendingJobs.length,
        itemBuilder: (context, index) {
          final job = trendingJobs[index];

          return Card(
            margin: const EdgeInsets.only(
              bottom: 16,
            ),
            elevation: 3,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [

                  Row(
                    children: [

                      CircleAvatar(
                        radius: 25,
                        child: Text(
                          job["company"][0],
                          style: const TextStyle(
                            fontWeight:
                            FontWeight.bold,
                          ),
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
                              style:
                              const TextStyle(
                                fontSize: 18,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                              height: 4,
                            ),

                            Text(
                              job["company"],
                            ),
                          ],
                        ),
                      ),

                      Container(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration:
                        BoxDecoration(
                          color:
                          Colors.green.shade100,
                          borderRadius:
                          BorderRadius.circular(
                            20,
                          ),
                        ),
                        child: Text(
                          job["trend"],
                          style:
                          const TextStyle(
                            color:
                            Colors.green,
                            fontWeight:
                            FontWeight.bold,
                          ),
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

                      Text(
                        job["location"],
                      ),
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

                      Text(
                        job["salary"],
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      icon: const Icon(
                        Icons.arrow_forward,
                      ),
                      label: const Text(
                        "View Details",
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
            ),
          );
        },
      ),
    );
  }
}