import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              // Header
              Row(
                children: [
                  CircleAvatar(
                    radius: 25,
                    child: Icon(
                      Icons.person,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment.start,
                      children: const [
                        Text(
                          "Welcome Back 👋",
                          style: TextStyle(
                            color: Colors.grey,
                          ),
                        ),
                        Text(
                          "Aryan",
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight:
                            FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.notifications,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              // Search
              TextField(
                decoration: InputDecoration(
                  hintText:
                  "Search jobs, companies...",
                  prefixIcon:
                  const Icon(Icons.search),
                  border:
                  OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(
                      15,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 25),

              // AI Banner
              Container(
                width: double.infinity,
                padding:
                const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius:
                  BorderRadius.circular(20),
                  gradient:
                  const LinearGradient(
                    colors: [
                      Color(0xFF2563EB),
                      Color(0xFF7C3AED),
                    ],
                  ),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                        children: [
                          Text(
                            "AI Career Assistant",
                            style: TextStyle(
                              color:
                              Colors.white,
                              fontSize: 20,
                              fontWeight:
                              FontWeight
                                  .bold,
                            ),
                          ),
                          SizedBox(height: 10),
                          Text(
                            "Get personalized job recommendations and interview preparation.",
                            style: TextStyle(
                              color:
                              Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.smart_toy,
                      color: Colors.white,
                      size: 50,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              const Text(
                "Job Statistics",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  Expanded(
                    child: _statCard(
                      "Applied",
                      "12",
                      Icons.work,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _statCard(
                      "Saved",
                      "24",
                      Icons.bookmark,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  Expanded(
                    child: _statCard(
                      "Interviews",
                      "4",
                      Icons.people,
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: _statCard(
                      "Offers",
                      "1",
                      Icons.verified,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                "Quick Actions",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.3,
                children: [

                  _actionCard(
                    "Resume Builder",
                    Icons.description,
                  ),

                  _actionCard(
                    "AI Chat",
                    Icons.smart_toy,
                  ),

                  _actionCard(
                    "Mock Interview",
                    Icons.record_voice_over,
                  ),

                  _actionCard(
                    "Salary Predictor",
                    Icons.attach_money,
                  ),
                ],
              ),

              const SizedBox(height: 25),

              const Text(
                "Recommended Jobs",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 15),

              _jobCard(
                title:
                "Flutter Developer",
                company:
                "Tech Solutions",
                location:
                "Remote",
              ),

              _jobCard(
                title:
                "AI Engineer",
                company:
                "NexHire AI",
                location:
                "Bangalore",
              ),

              _jobCard(
                title:
                "Backend Developer",
                company:
                "CloudWorks",
                location:
                "Hybrid",
              ),

              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  static Widget _statCard(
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
            Icon(icon, size: 35),
            const SizedBox(height: 10),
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

  static Widget _actionCard(
      String title,
      IconData icon,
      ) {
    return Card(
      child: InkWell(
        onTap: () {},
        borderRadius:
        BorderRadius.circular(12),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 40,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign:
              TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  static Widget _jobCard({
    required String title,
    required String company,
    required String location,
  }) {
    return Card(
      margin:
      const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: const CircleAvatar(
          child: Icon(Icons.work),
        ),
        title: Text(title),
        subtitle: Text(
          "$company • $location",
        ),
        trailing: ElevatedButton(
          onPressed: () {},
          child: const Text("Apply"),
        ),
      ),
    );
  }
}