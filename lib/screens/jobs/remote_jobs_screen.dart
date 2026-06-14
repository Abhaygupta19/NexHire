import 'package:flutter/material.dart';

import '../../config/routes/app_routes.dart';

class RemoteJobsScreen extends StatefulWidget {
  const RemoteJobsScreen({super.key});

  @override
  State<RemoteJobsScreen> createState() =>
      _RemoteJobsScreenState();
}

class _RemoteJobsScreenState
    extends State<RemoteJobsScreen> {

  final List<Map<String, dynamic>>
  remoteJobs = [
    {
      "title": "Flutter Developer",
      "company": "Google",
      "salary": "₹18 LPA",
      "type": "Remote",
      "experience": "2+ Years",
    },
    {
      "title": "AI Engineer",
      "company": "OpenAI",
      "salary": "₹25 LPA",
      "type": "Remote",
      "experience": "3+ Years",
    },
    {
      "title": "Backend Developer",
      "company": "Microsoft",
      "salary": "₹20 LPA",
      "type": "Remote",
      "experience": "2+ Years",
    },
    {
      "title": "Data Scientist",
      "company": "Amazon",
      "salary": "₹22 LPA",
      "type": "Remote",
      "experience": "1+ Years",
    },
    {
      "title": "DevOps Engineer",
      "company": "IBM",
      "salary": "₹19 LPA",
      "type": "Remote",
      "experience": "2+ Years",
    },
  ];

  final Set<int> savedJobs = {};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Remote Jobs",
        ),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: remoteJobs.length,
        itemBuilder: (context, index) {
          final job = remoteJobs[index];
          final isSaved =
          savedJobs.contains(index);

          return Card(
            elevation: 3,
            margin:
            const EdgeInsets.only(
              bottom: 16,
            ),
            child: Padding(
              padding:
              const EdgeInsets.all(
                16,
              ),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                  Row(
                    children: [

                      CircleAvatar(
                        radius: 25,
                        child: Text(
                          job["company"][0],
                        ),
                      ),

                      const SizedBox(
                        width: 12,
                      ),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [

                            Text(
                              job["title"],
                              style:
                              const TextStyle(
                                fontSize: 18,
                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),

                            Text(
                              job["company"],
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        icon: Icon(
                          isSaved
                              ? Icons.bookmark
                              : Icons
                              .bookmark_border,
                        ),
                        onPressed: () {
                          setState(() {
                            if (isSaved) {
                              savedJobs.remove(
                                index,
                              );
                            } else {
                              savedJobs.add(
                                index,
                              );
                            }
                          });
                        },
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  Row(
                    children: [

                      const Icon(
                        Icons.work_outline,
                        size: 18,
                      ),

                      const SizedBox(
                        width: 5,
                      ),

                      Text(
                        job["type"],
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Row(
                    children: [

                      const Icon(
                        Icons
                            .currency_rupee,
                        size: 18,
                      ),

                      const SizedBox(
                        width: 5,
                      ),

                      Text(
                        job["salary"],
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Row(
                    children: [

                      const Icon(
                        Icons.school,
                        size: 18,
                      ),

                      const SizedBox(
                        width: 5,
                      ),

                      Text(
                        job["experience"],
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  Row(
                    children: [

                      Expanded(
                        child:
                        OutlinedButton(
                          onPressed: () {
                            Navigator.pushNamed(
                              context,
                              AppRoutes
                                  .jobDetails,
                              arguments:
                              job,
                            );
                          },
                          child:
                          const Text(
                            "View Details",
                          ),
                        ),
                      ),

                      const SizedBox(
                        width: 10,
                      ),

                      Expanded(
                        child:
                        ElevatedButton(
                          onPressed: () {
                            ScaffoldMessenger
                                .of(
                              context,
                            )
                                .showSnackBar(
                              SnackBar(
                                content:
                                Text(
                                  "Applied for ${job["title"]}",
                                ),
                              ),
                            );
                          },
                          child:
                          const Text(
                            "Apply Now",
                          ),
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