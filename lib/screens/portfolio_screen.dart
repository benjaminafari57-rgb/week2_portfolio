import 'package:flutter/material.dart';
import '../widgets/header_section.dart';
import '../models/portfolio_data.dart';

class PortfolioScreen extends StatelessWidget {
  final PortfolioData data;

  const PortfolioScreen({super.key, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Professional Portfolio'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header Section
            HeaderSection(name: data.name, title: data.title),
            
            const SizedBox(height: 40),

            // About Me Section
            const Text(
              'About Me', 
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Text(
              data.bio, 
              style: const TextStyle(fontSize: 16, height: 1.5),
            ),

            const SizedBox(height: 30),

            // Skills Section
            const Text(
              'Skills', 
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            Wrap(
              spacing: 10,
              runSpacing: 10, // Added vertical spacing for wrapped chips
              children: data.skills.map((skill) => Chip(
                label: Text(skill),
                backgroundColor: Colors.blue.withOpacity(0.1),
                side: BorderSide(color: Colors.blue.withOpacity(0.2)),
              )).toList(),
            ),

            const SizedBox(height: 30), // Fixed the comma here

            // Education Section
            const Text(
              'Education', 
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const Divider(),
            ...data.education.map((edu) => ListTile(
              contentPadding: EdgeInsets.zero,
              leading: const Icon(Icons.school, color: Colors.blue),
              title: Text(
                edu.degree, 
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text('${edu.institution} • ${edu.year}'),
            )),
            
            // Extra padding at bottom for better scrolling feel
            const SizedBox(height: 50),
          ],
        ),
      ),
    );
  }
}