import 'package:flutter/material.dart';

class SupportScreen extends StatelessWidget {
  SupportScreen({super.key});

  final String aboutApp = '''
Darshan Nepal is your digital companion for exploring the cultural, spiritual, and natural wonders of Nepal. 
From sacred temples and hidden gems to breathtaking mountain towns — we bring you authentic, localized, 
and curated travel experiences at your fingertips.
  ''';

  final List<Map<String, String>> supportTeam = [
    {
      'name': 'Bishal Kumar Yadav',
      'email': 'bishalyadav246@gmail.com',
      'phone': '9824258091',
    },
    {
      'name': 'Rajiv Kumar Yadav',
      'email': 'rk4222244@gmail.com',
      'phone': '9825734647',
    },
    {
      'name': 'Gargi Jha',
      'email': 'jhagargi987@gmail.com',
      'phone': '-',
    },
    {
      'name': 'Technical Team',
      'email': 'technicalfact996@gmail.com',
      'phone': '9834652467',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        title: const Text('Support'),
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: ListView(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.deepPurple.shade50,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "About Darshan Nepal",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.deepPurple,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    aboutApp,
                    style: const TextStyle(fontSize: 15),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            const Text(
              "Support Team",
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple),
            ),
            const SizedBox(height: 10),
            ...supportTeam.map((member) => Card(
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12)),
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: const CircleAvatar(
                      backgroundColor: Colors.deepPurple,
                      child: Icon(Icons.person, color: Colors.white),
                    ),
                    title: Text(member['name'] ?? ''),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("📧 ${member['email']}"),
                        if (member['phone'] != '-')
                          Text("📞 ${member['phone']}"),
                      ],
                    ),
                  ),
                )),
            const SizedBox(height: 20),
            Center(
              child: Text(
                "Thank you for using Darshan Nepal!",
                style: TextStyle(
                  color: Colors.grey.shade600,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
