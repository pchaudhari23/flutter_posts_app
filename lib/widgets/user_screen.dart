import 'package:flutter/material.dart';
import '../models/user.dart';

class UserScreen extends StatelessWidget {
  final User user;
  const UserScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('User Profile'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          // 🔹 Avatar & Name
          Center(
            child: Column(
              children: [
                CircleAvatar(
                  radius: 40,
                  child: Text(
                    user.name[0],
                    style: const TextStyle(fontSize: 32),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  user.name,
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  '@${user.username}',
                  style: const TextStyle(color: Colors.grey),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 🔹 Contact Info
          _infoCard(
            icon: Icons.phone,
            title: 'Phone',
            value: user.phone,
          ),
          _infoCard(
            icon: Icons.web,
            title: 'Website',
            value: user.website,
          ),
          _infoCard(
            icon: Icons.email,
            title: 'Email',
            value: user.email,
          ),

          const SizedBox(height: 16),

          // 🔹 Address
          _infoCard(
            icon: Icons.location_on,
            title: 'Address',
            value:
                '${user.address.street}, ${user.address.city}',
          ),

          // 🔹 Company
          _infoCard(
            icon: Icons.business,
            title: 'Company',
            value: user.company.name,
          ),
        ],
      ),
    );
  }

  Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(icon, color: Colors.blue),
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
