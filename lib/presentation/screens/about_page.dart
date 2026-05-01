import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  /// 🔹 Reusable Card Widget (Same Design Everywhere)
  Widget buildInfoCard({
    required IconData icon,
    required String title,
    required String description,
    required Color color,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.08),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: color.withOpacity(0.3)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: color, size: 22),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 14,
                    height: 1.5,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text("About Developer"),
        centerTitle: true,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            children: [

              /// 🔹 Profile Section
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: const Column(
                  children: [
                    CircleAvatar(
                      radius: 45,
                      backgroundImage: AssetImage("assets/images/profile.jpg"),
                    ),
                    SizedBox(height: 12),
                    Text(
                      "Mohammad Sakib Khan",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 6),
                    Text(
                      "Computer Science & Engineer\nMobile & Web Developer",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.grey,
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),

              /// 🔹 About
              buildInfoCard(
                icon: Icons.info_outline,
                title: "About Me",
                description:
                "I am a passionate mobile and web developer with a strong background in backend development.",
                color: const Color(0xFF21BF73),
              ),

              /// 🔹 Project Purpose
              buildInfoCard(
                icon: Icons.school,
                title: "Project Purpose",
                description:
                "This Number System Calculator app is a voluntary and unpaid project created to help my students practice and solve ICT mathematics more efficiently.",
                color: const Color(0xFF21BF73),
              ),

              /// 🔹 Goal
              buildInfoCard(
                icon: Icons.flag_outlined,
                title: "My Goal",
                description:
                "To make learning simple, accessible, and effective for everyone.",
                color: const Color(0xFF21BF73),
              ),

              /// 🔹 Contact
              buildInfoCard(
                icon: Icons.email_outlined,
                title: "Contact Me",
                description:
                "For any queries, feel free to reach out:\n2107sakibkhan@gmail.com",
                color: Colors.blue,
              ),
            ],
          ),
        ),
      ),
    );
  }
}