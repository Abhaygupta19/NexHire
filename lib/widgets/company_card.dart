import 'package:flutter/material.dart';

class CompanyCard extends StatelessWidget {
  final String companyName;
  final String industry;
  final double rating;
  final int openJobs;
  final String companySize;
  final bool isFollowing;

  final VoidCallback? onTap;
  final VoidCallback? onFollow;
  final VoidCallback? onViewProfile;

  const CompanyCard({
    super.key,
    required this.companyName,
    required this.industry,
    required this.rating,
    required this.openJobs,
    required this.companySize,
    this.isFollowing = false,
    this.onTap,
    this.onFollow,
    this.onViewProfile,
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
                    radius: 28,
                    child: Text(
                      companyName.isNotEmpty
                          ? companyName[0]
                          .toUpperCase()
                          : "C",
                      style:
                      const TextStyle(
                        fontSize: 22,
                        fontWeight:
                        FontWeight.bold,
                      ),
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
                          companyName,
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
                          industry,
                          style:
                          TextStyle(
                            color:
                            Colors.grey[600],
                          ),
                        ),
                      ],
                    ),
                  ),

                  ElevatedButton(
                    onPressed: onFollow,
                    child: Text(
                      isFollowing
                          ? "Following"
                          : "Follow",
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 16),

              Row(
                children: [

                  const Icon(
                    Icons.star,
                    color: Colors.amber,
                    size: 20,
                  ),

                  const SizedBox(width: 5),

                  Text(
                    rating.toString(),
                  ),

                  const Spacer(),

                  const Icon(
                    Icons.work,
                    size: 20,
                  ),

                  const SizedBox(width: 5),

                  Text(
                    "$openJobs Jobs",
                  ),
                ],
              ),

              const SizedBox(height: 10),

              Row(
                children: [

                  const Icon(
                    Icons.groups,
                    size: 20,
                  ),

                  const SizedBox(width: 5),

                  Text(companySize),
                ],
              ),

              const SizedBox(height: 16),

              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed:
                  onViewProfile,
                  child: const Text(
                    "View Company Profile",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}