import 'package:flutter/material.dart';

class JobsScreen extends StatefulWidget {
  const JobsScreen({super.key});

  @override
  State<JobsScreen> createState() =>
      _JobsScreenState();
}

class _JobsScreenState extends State<JobsScreen> {
  final TextEditingController
  _searchController =
  TextEditingController();

  String selectedFilter = "All";

  final List<String> filters = [
    "All",
    "Remote",
    "Hybrid",
    "Full-Time",
    "Part-Time",
  ];

  final List<Map<String, dynamic>>
  jobs = [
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
    {
      "title": "Data Scientist",
      "company": "Amazon",
      "location": "Remote",
      "salary": "₹20 LPA",
    },
  ];

  Future<void> _refreshJobs() async {
    await Future.delayed(
      const Duration(seconds: 1),
    );
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>>
  get filteredJobs {
    if (selectedFilter == "All") {
      return jobs;
    }

    return jobs.where((job) {
      return job["location"]
          .toString()
          .toLowerCase()
          .contains(
        selectedFilter
            .toLowerCase(),
      ) ||
          selectedFilter ==
              "Full-Time" ||
          selectedFilter ==
              "Part-Time";
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _refreshJobs,
        child: ListView(
          padding:
          const EdgeInsets.all(16),
          children: [

            const Text(
              "Find Your Dream Job",
              style: TextStyle(
                fontSize: 28,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 20),

            // Search
            TextField(
              controller:
              _searchController,
              decoration:
              InputDecoration(
                hintText:
                "Search jobs...",
                prefixIcon:
                const Icon(
                  Icons.search,
                ),
                border:
                OutlineInputBorder(
                  borderRadius:
                  BorderRadius
                      .circular(
                    12,
                  ),
                ),
              ),
              onChanged: (_) {
                setState(() {});
              },
            ),

            const SizedBox(height: 20),

            // Filters
            SizedBox(
              height: 45,
              child: ListView.builder(
                scrollDirection:
                Axis.horizontal,
                itemCount:
                filters.length,
                itemBuilder:
                    (context, index) {
                  final filter =
                  filters[index];

                  return Padding(
                    padding:
                    const EdgeInsets
                        .only(
                      right: 8,
                    ),
                    child: ChoiceChip(
                      label:
                      Text(filter),
                      selected:
                      selectedFilter ==
                          filter,
                      onSelected:
                          (value) {
                        setState(() {
                          selectedFilter =
                              filter;
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Available Jobs",
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            ...filteredJobs
                .where((job) {
              final query =
              _searchController
                  .text
                  .toLowerCase();

              return job["title"]
                  .toString()
                  .toLowerCase()
                  .contains(query) ||
                  job["company"]
                      .toString()
                      .toLowerCase()
                      .contains(query);
            }).map(
                  (job) => Card(
                margin:
                const EdgeInsets.only(
                  bottom: 12,
                ),
                child: ListTile(
                  contentPadding:
                  const EdgeInsets
                      .all(16),

                  leading:
                  CircleAvatar(
                    child: Text(
                      job["company"]
                          .toString()[0],
                    ),
                  ),

                  title: Text(
                    job["title"],
                    style:
                    const TextStyle(
                      fontWeight:
                      FontWeight
                          .bold,
                    ),
                  ),

                  subtitle: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      const SizedBox(
                          height: 4),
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
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushNamed(
                        context,
                        '/job-details',
                        arguments: job,
                      );
                    },
                    child: const Text(
                      "View",
                    ),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            const Text(
              "Trending Jobs",
              style: TextStyle(
                fontSize: 20,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(
              height: 180,
              child: ListView(
                scrollDirection:
                Axis.horizontal,
                children: [

                  _trendingCard(
                    "AI Engineer",
                    "₹20 LPA",
                  ),

                  _trendingCard(
                    "Cloud Engineer",
                    "₹18 LPA",
                  ),

                  _trendingCard(
                    "Data Scientist",
                    "₹22 LPA",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _trendingCard(
      String title,
      String salary,
      ) {
    return Container(
      width: 180,
      margin:
      const EdgeInsets.only(
        right: 12,
      ),
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius:
        BorderRadius.circular(16),
      ),
      child: Card(
        child: Padding(
          padding:
          const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment:
            MainAxisAlignment.center,
            children: [

              const Icon(
                Icons.trending_up,
                size: 40,
              ),

              const SizedBox(height: 12),

              Text(
                title,
                textAlign:
                TextAlign.center,
                style:
                const TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              Text(salary),
            ],
          ),
        ),
      ),
    );
  }
}