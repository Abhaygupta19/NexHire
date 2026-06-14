import 'package:flutter/material.dart';

class CompanyDetailsScreen extends StatefulWidget {
  const CompanyDetailsScreen({super.key});

  @override
  State<CompanyDetailsScreen> createState() => _CompanyDetailsScreenState();
}

class _CompanyDetailsScreenState extends State<CompanyDetailsScreen> {
  bool isFollowing = false;

  @override
  Widget build(BuildContext context) {
    final company = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    if (company == null) {
      return Scaffold(
        appBar: AppBar(title: const Text("Details")),
        body: const Center(child: Text("Company not found")),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text("Company Details")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  CircleAvatar(
                    radius: 50,
                    child: Text(
                      (company["name"] as String?)?[0] ?? "C",
                      style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    company["name"] ?? "Unknown",
                    style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    company["industry"] ?? "Industry",
                    style: const TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    _infoRow(Icons.location_on, "Location", company["location"] ?? "Unknown"),
                    const Divider(),
                    _infoRow(Icons.people, "Employees", company["employees"] ?? "N/A"),
                    const Divider(),
                    _infoRow(Icons.star, "Rating", (company["rating"] ?? 0.0).toString()),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            const Text("About Company", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text(
              'This company is a leading organization in technology and innovation. It offers excellent career opportunities and continuous learning programs.',
              style: TextStyle(height: 1.6),
            ),
            const SizedBox(height: 25),
            const Text("Open Positions", style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _jobTile("Flutter Developer", "Remote"),
            _jobTile("Backend Engineer", "Hybrid"),
            const SizedBox(height: 25),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: Icon(isFollowing ? Icons.check : Icons.person_add),
                    label: Text(isFollowing ? "Following" : "Follow"),
                    onPressed: () {
                      setState(() => isFollowing = !isFollowing);
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text(isFollowing ? "Following ${company["name"]}" : "Unfollowed ${company["name"]}")),
                      );
                    },
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton.icon(
                    icon: const Icon(Icons.language),
                    label: const Text("Website"),
                    onPressed: () {},
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String title, String value) {
    return Row(
      children: [
        Icon(icon),
        const SizedBox(width: 12),
        Text("$title: ", style: const TextStyle(fontWeight: FontWeight.bold)),
        Expanded(child: Text(value)),
      ],
    );
  }

  Widget _jobTile(String title, String type) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: const Icon(Icons.work),
        title: Text(title),
        subtitle: Text(type),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
