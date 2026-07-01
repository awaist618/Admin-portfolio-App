import 'package:flutter/material.dart';

class ExperienceManagementPage extends StatefulWidget {
  const ExperienceManagementPage({super.key});

  @override
  State<ExperienceManagementPage> createState() => _ExperienceManagementPageState();
}

class _ExperienceManagementPageState extends State<ExperienceManagementPage> {
  final List<Map<String, dynamic>> _experiences = [
    {
      'company': 'Google',
      'position': 'Senior Developer',
      'start': 'Jan 2022',
      'end': 'Present',
      'desc': 'Leading the Flutter team...',
      'tech': ['Flutter', 'Dart', 'GCP']
    }
  ];

  void _addExperience() {
    final companyCtrl = TextEditingController();
    final posCtrl = TextEditingController();
    final startCtrl = TextEditingController();
    final endCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Experience'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(controller: companyCtrl, decoration: const InputDecoration(labelText: 'Company')),
              TextField(controller: posCtrl, decoration: const InputDecoration(labelText: 'Position')),
              Row(
                children: [
                  Expanded(child: TextField(controller: startCtrl, decoration: const InputDecoration(labelText: 'Start Date'))),
                  const SizedBox(width: 16),
                  Expanded(child: TextField(controller: endCtrl, decoration: const InputDecoration(labelText: 'End Date'))),
                ],
              ),
              TextField(controller: descCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'Responsibilities')),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(
            onPressed: () {
              setState(() => _experiences.add({
                'company': companyCtrl.text,
                'position': posCtrl.text,
                'start': startCtrl.text,
                'end': endCtrl.text,
                'desc': descCtrl.text,
                'tech': []
              }));
              Navigator.pop(context);
            },
            child: const Text('Save'),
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
        title: const Text('Work Experience'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(24),
        itemCount: _experiences.length,
        separatorBuilder: (context, index) => const SizedBox(height: 16),
        itemBuilder: (context, index) {
          final exp = _experiences[index];
          return Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(exp['position'], style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                      onPressed: () => setState(() => _experiences.removeAt(index)),
                    ),
                  ],
                ),
                Text(exp['company'], style: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.w600)),
                const SizedBox(height: 4),
                Text('${exp['start']} - ${exp['end']}', style: const TextStyle(color: Colors.black54, fontSize: 12)),
                const SizedBox(height: 12),
                Text(exp['desc'], style: const TextStyle(fontSize: 14)),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addExperience,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
