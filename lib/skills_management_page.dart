import 'package:flutter/material.dart';

class SkillsManagementPage extends StatefulWidget {
  const SkillsManagementPage({super.key});

  @override
  State<SkillsManagementPage> createState() => _SkillsManagementPageState();
}

class _SkillsManagementPageState extends State<SkillsManagementPage> {
  final List<Map<String, dynamic>> _skills = [
    {'name': 'Flutter', 'rating': 5, 'category': 'Frontend'},
    {'name': 'Firebase', 'rating': 4, 'category': 'Backend'},
    {'name': 'Dart', 'rating': 5, 'category': 'Frontend'},
  ];

  final List<String> _categories = ['Frontend', 'Backend', 'Database', 'Cloud', 'Tools', 'Soft Skills'];

  void _addSkill() {
    String name = '';
    int rating = 3;
    String category = _categories[0];

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add New Skill'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                decoration: const InputDecoration(labelText: 'Skill Name'),
                onChanged: (val) => name = val,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                value: category,
                items: _categories.map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
                onChanged: (val) => setDialogState(() => category = val!),
                decoration: const InputDecoration(labelText: 'Category'),
              ),
              const SizedBox(height: 16),
              const Text('Proficiency'),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(5, (index) => IconButton(
                  icon: Icon(
                    index < rating ? Icons.star : Icons.star_border,
                    color: Colors.orange,
                  ),
                  onPressed: () => setDialogState(() => rating = index + 1),
                )),
              ),
            ],
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(
              onPressed: () {
                if (name.isNotEmpty) {
                  setState(() => _skills.add({'name': name, 'rating': rating, 'category': category}));
                  Navigator.pop(context);
                }
              },
              child: const Text('Add'),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('Skills Overview'),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: _categories.map((cat) => _buildCategorySection(cat)).toList(),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _addSkill,
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildCategorySection(String category) {
    final catSkills = _skills.where((s) => s['category'] == category).toList();
    if (catSkills.isEmpty) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0),
          child: Text(
            category,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.deepPurple),
          ),
        ),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 3,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
          ),
          itemCount: catSkills.length,
          itemBuilder: (context, index) {
            final skill = catSkills[index];
            return Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(skill['name'], style: const TextStyle(fontWeight: FontWeight.w600)),
                  ),
                  Row(
                    children: List.generate(5, (i) => Icon(
                      index < skill['rating'] ? Icons.star : Icons.star_border,
                      size: 14,
                      color: i < skill['rating'] ? Colors.orange : Colors.grey[300],
                    )),
                  ),
                  IconButton(
                    icon: const Icon(Icons.delete_outline, size: 18, color: Colors.redAccent),
                    onPressed: () => setState(() => _skills.remove(skill)),
                  )
                ],
              ),
            );
          },
        ),
      ],
    );
  }
}
