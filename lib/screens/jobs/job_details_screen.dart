import 'package:flutter/material.dart';

class JobDetailsScreen extends StatefulWidget {
  final Map<String, dynamic> job;
  const JobDetailsScreen({super.key, required this.job});

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.job['title'] ?? 'Job Details')),
      body: const Center(child: Text('Job details implementation here')),
    );
  }
}
