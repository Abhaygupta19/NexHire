import 'package:flutter/material.dart';

import '../../config/routes/app_routes.dart';

class AppliedJobsScreen extends StatefulWidget {
  const AppliedJobsScreen({super.key});

  @override
  State<AppliedJobsScreen> createState() =>
      _AppliedJobsScreenState();
}

class _AppliedJobsScreenState
    extends State<AppliedJobsScreen> {

  final List<Map<String, dynamic>>
  appliedJobs = [
    {
      "title": "Flutter Developer",
      "company": "Google",
      "location": "Remote",
      "salary": "₹12 LPA",
      "status": "Under Review",
      "appliedDate": "10 Jun 2026",
    },
    {
      "title": "AI Engineer",
      "company": "OpenAI",
      "location": "Hybrid",
      "salary": "₹18 LPA",
      "status": "Interview Scheduled",
      "appliedDate": "08 Jun 2026",
    },
    {
      "title": "Backend Developer",
      "company": "Microsoft",
      "location": "Bangalore",
      "salary": "₹15 LPA",
      "status": "Rejected",
      "appliedDate": "01 Jun 2026",
    },
  ];

  Color getStatusColor(String status) {
    switch (status) {
      case "Interview Scheduled":
        return Colors.green;
      case "Under Review":
        return Colors.orange;
      case "Rejected":
        return Colors.red;
      case "Accepted":
        return Colors.blue;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Applied Jobs",
        ),
      ),
      body: appliedJobs.isEmpty
          ? const Center(
        child: Text(
          "No Applications Yet",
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
        appliedJobs.length,
        itemBuilder:
            (context, index) {
          final job =
          appliedJobs[index];

          return Card(
            margin:
            const EdgeInsets.only(
              bottom: 14,
            ),
            elevation: 2,
            child: Padding(
              padding:
              const EdgeInsets
                  .all(16),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,
                children: [

                  Row(
                    children: [

                      CircleAvatar(
                        child: Text(
                          job["company"]
                          [0],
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
                                fontSize:
                                18,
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

                  const SizedBox(
                    height: 15,
                  ),

                  Row(
                    children: [
                      const Icon(
                        Icons.location_on,
                        size: 18,
                      ),
                      const SizedBox(
                        width: 5,
                      ),
                      Text(
                        job["location"],
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Row(
                    children: [
                      const Icon(
                        Icons.currency_rupee,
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
                    height: 10,
                  ),

                  Row(
                    children: [

                      Container(
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration:
                        BoxDecoration(
                          color:
                          getStatusColor(
                            job["status"],
                          ).withOpacity(
                            0.15,
                          ),
                          borderRadius:
                          BorderRadius
                              .circular(
                            20,
                          ),
                        ),
                        child: Text(
                          job["status"],
                          style:
                          TextStyle(
                            color:
                            getStatusColor(
                              job["status"],
                            ),
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ),

                      const Spacer(),

                      Text(
                        "Applied: ${job["appliedDate"]}",
                        style:
                        const TextStyle(
                          color:
                          Colors.grey,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                    height: 15,
                  ),

                  SizedBox(
                    width:
                    double.infinity,
                    child:
                    ElevatedButton(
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
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}