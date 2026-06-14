import 'package:flutter/material.dart';

class JobCard extends StatelessWidget {
  final String jobTitle;
  final String companyName;
  final String location;
  final String salary;
  final String jobType;
  final String experience;
  final bool isSaved;
  final VoidCallback? onTap;
  final VoidCallback? onApply;
  final VoidCallback? onSave;

  const JobCard({
    super.key,
    required this.jobTitle,
    required this.companyName,
    required this.location,
    required this.salary,
    required this.jobType,
    required this.experience,
    this.isSaved = false,
    this.onTap,
    this.onApply,
    this.onSave,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius:
        BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius:
        BorderRadius.circular(16),
        onTap: onTap,
        child: Padding(
          padding:
          const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              Row(
                children: [

                  CircleAvatar(
                    radius: 24,
                    child: Text(
                      companyName
                          .isNotEmpty
                          ? companyName[0]
                          .toUpperCase()
                          : "C",
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: Column(
                      crossAxisAlignment:
                      CrossAxisAlignment
                          .start,
                      children: [

                        Text(
                          jobTitle,
                          style:
                          const TextStyle(
                            fontSize: 18,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 4,
                        ),

                        Text(
                          companyName,
                          style:
                          TextStyle(
                            color:
                            Colors
                                .grey[700],
                          ),
                        ),
                      ],
                    ),
                  ),

                  IconButton(
                    onPressed: onSave,
                    icon: Icon(
                      isSaved
                          ? Icons.bookmark
                          : Icons
                          .bookmark_border,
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

                  Expanded(
                    child: Text(
                      location,
                    ),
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

                  Text(salary),
                ],
              ),

              const SizedBox(height: 15),

              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [

                  Chip(
                    label: Text(jobType),
                  ),

                  Chip(
                    label: Text(experience),
                  ),
                ],
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  Expanded(
                    child: OutlinedButton(
                      onPressed: onTap,
                      child: const Text(
                        "View Details",
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: onApply,
                      child: const Text(
                        "Apply",
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}