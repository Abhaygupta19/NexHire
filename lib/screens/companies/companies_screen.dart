import 'package:flutter/material.dart';

import '../../config/routes/app_routes.dart';

class CompaniesScreen extends StatefulWidget {
  const CompaniesScreen({super.key});

  @override
  State<CompaniesScreen> createState() =>
      _CompaniesScreenState();
}

class _CompaniesScreenState
    extends State<CompaniesScreen> {

  final TextEditingController
  _searchController =
  TextEditingController();

  final List<Map<String, dynamic>>
  companies = [
    {
      "name": "Google",
      "industry": "Technology",
      "employees": "180,000+",
      "location": "Mountain View, USA",
      "rating": 4.8,
    },
    {
      "name": "Microsoft",
      "industry": "Technology",
      "employees": "220,000+",
      "location": "Redmond, USA",
      "rating": 4.7,
    },
    {
      "name": "Amazon",
      "industry": "E-Commerce",
      "employees": "1.5M+",
      "location": "Seattle, USA",
      "rating": 4.5,
    },
    {
      "name": "OpenAI",
      "industry": "Artificial Intelligence",
      "employees": "1,000+",
      "location": "San Francisco, USA",
      "rating": 4.9,
    },
    {
      "name": "IBM",
      "industry": "Cloud & AI",
      "employees": "280,000+",
      "location": "New York, USA",
      "rating": 4.4,
    },
  ];

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<Map<String, dynamic>>
  get filteredCompanies {
    if (_searchController.text.isEmpty) {
      return companies;
    }

    return companies.where((company) {
      return company["name"]
          .toString()
          .toLowerCase()
          .contains(
        _searchController.text
            .toLowerCase(),
      );
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Companies",
        ),
      ),
      body: Padding(
        padding:
        const EdgeInsets.all(16),
        child: Column(
          children: [

            TextField(
              controller:
              _searchController,
              decoration:
              InputDecoration(
                hintText:
                "Search Companies",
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

            Expanded(
              child: ListView.builder(
                itemCount:
                filteredCompanies
                    .length,
                itemBuilder:
                    (context, index) {
                  final company =
                  filteredCompanies[
                  index];

                  return Card(
                    margin:
                    const EdgeInsets
                        .only(
                      bottom: 12,
                    ),
                    child: ListTile(
                      contentPadding:
                      const EdgeInsets
                          .all(
                        16,
                      ),

                      leading:
                      CircleAvatar(
                        radius: 28,
                        child: Text(
                          company["name"]
                          [0],
                          style:
                          const TextStyle(
                            fontSize:
                            20,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),
                      ),

                      title: Text(
                        company["name"],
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
                            height: 6,
                          ),

                          Text(
                            company[
                            "industry"],
                          ),

                          Text(
                            company[
                            "location"],
                          ),

                          Row(
                            children: [
                              const Icon(
                                Icons.star,
                                color: Colors
                                    .amber,
                                size: 16,
                              ),
                              const SizedBox(
                                width: 4,
                              ),
                              Text(
                                company[
                                "rating"]
                                    .toString(),
                              ),
                            ],
                          ),
                        ],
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
                              .companyDetails,
                          arguments:
                          company,
                        );
                      },
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}