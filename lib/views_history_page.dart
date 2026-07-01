import 'package:flutter/material.dart';

class ViewsHistoryPage extends StatelessWidget {
  const ViewsHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Mock data for demonstration
    final List<Map<String, String>> visitorLogs = [
      {'email': 'alex.dev@gmail.com', 'time': '2023-10-27 14:30', 'device': 'Windows'},
      {'email': 'sarah.recruiter@yahoo.com', 'time': '2023-10-27 11:15', 'device': 'iPhone'},
      {'email': 'john.doe.hr@microsoft.com', 'time': '2023-10-26 16:45', 'device': 'Android'},
      {'email': 'emily_design@outlook.com', 'time': '2023-10-26 09:20', 'device': 'MacBook'},
      {'email': 'mark.tech_lead@google.com', 'time': '2023-10-25 18:10', 'device': 'Linux'},
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('Portfolio Views'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(24),
            color: Colors.deepPurple.withOpacity(0.05),
            child: Column(
              children: [
                const Text(
                  'Total Unique Visitors',
                  style: TextStyle(color: Colors.black54, fontSize: 14),
                ),
                const Text(
                  '1,248',
                  style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.deepPurple),
                ),
                const SizedBox(height: 8),
                Text(
                  'Tracking active engagement from your website',
                  style: TextStyle(color: Colors.grey[600], fontSize: 12),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.separated(
              padding: const EdgeInsets.all(24),
              itemCount: visitorLogs.length,
              separatorBuilder: (context, index) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final log = visitorLogs[index];
                return Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: Colors.green.withOpacity(0.1),
                        child: const Icon(Icons.person_outline, color: Colors.green, size: 20),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              log['email']!,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              'Viewed via ${log['device']}',
                              style: TextStyle(color: Colors.grey[600], fontSize: 12),
                            ),
                          ],
                        ),
                      ),
                      Text(
                        log['time']!,
                        style: const TextStyle(color: Colors.black45, fontSize: 12),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
