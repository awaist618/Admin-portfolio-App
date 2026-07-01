import 'package:flutter/material.dart';
import 'add_portfolio_page.dart';
import 'add_certification_page.dart';

class ManagePortfolioPage extends StatefulWidget {
  const ManagePortfolioPage({super.key});

  @override
  State<ManagePortfolioPage> createState() => _ManagePortfolioPageState();
}

class _ManagePortfolioPageState extends State<ManagePortfolioPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;

  // Mock data for demonstration
  final List<Map<String, String>> _portfolios = [
    {
      'title': 'E-Commerce App',
      'role': 'Full Stack Developer',
      'date': 'Oct 2023',
    },
    {
      'title': 'Fitness Tracker',
      'role': 'Mobile Developer',
      'date': 'Aug 2023',
    },
  ];

  final List<Map<String, String>> _certifications = [
    {
      'name': 'Google Cloud Architect',
      'org': 'Google Cloud',
      'date': 'Jan 2024',
    },
    {
      'name': 'Flutter Advanced',
      'org': 'Udemy',
      'date': 'Dec 2023',
    },
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          'Manage Content',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.deepPurple,
          unselectedLabelColor: Colors.black54,
          indicatorColor: Colors.deepPurple,
          tabs: const [
            Tab(text: 'Portfolios'),
            Tab(text: 'Certifications'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildListSection(
            items: _portfolios,
            titleKey: 'title',
            subtitleKey: 'role',
            dateKey: 'date',
            onEdit: (index) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPortfolioPage()));
            },
            onDelete: (index) {
              setState(() => _portfolios.removeAt(index));
            },
          ),
          _buildListSection(
            items: _certifications,
            titleKey: 'name',
            subtitleKey: 'org',
            dateKey: 'date',
            onEdit: (index) {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const AddCertificationPage()));
            },
            onDelete: (index) {
              setState(() => _certifications.removeAt(index));
            },
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_tabController.index == 0) {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPortfolioPage()));
          } else {
            Navigator.push(context, MaterialPageRoute(builder: (context) => const AddCertificationPage()));
          }
        },
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildListSection({
    required List<Map<String, String>> items,
    required String titleKey,
    required String subtitleKey,
    required String dateKey,
    required Function(int) onEdit,
    required Function(int) onDelete,
  }) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.folder_open, size: 64, color: Colors.grey[300]),
            const SizedBox(height: 16),
            const Text('No items found', style: TextStyle(color: Colors.black54, fontSize: 16)),
          ],
        ),
      );
    }

    return ListView.separated(
      padding: const EdgeInsets.all(24),
      itemCount: items.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final item = items[index];
        return Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            leading: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.deepPurple.withOpacity(0.05),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                _tabController.index == 0 ? Icons.work_outline : Icons.verified_user_outlined,
                color: Colors.deepPurple,
              ),
            ),
            title: Text(
              item[titleKey]!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 4),
                Text(item[subtitleKey]!, style: TextStyle(color: Colors.grey[600])),
                const SizedBox(height: 2),
                Text(item[dateKey]!, style: TextStyle(color: Colors.grey[400], fontSize: 12)),
              ],
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  icon: const Icon(Icons.edit_outlined, color: Colors.blue),
                  onPressed: () => onEdit(index),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline, color: Colors.redAccent),
                  onPressed: () => _showDeleteDialog(index, onDelete),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _showDeleteDialog(int index, Function(int) onDelete) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: const Text('Are you sure you want to remove this item? This action cannot be undone.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              onDelete(index);
              Navigator.pop(context);
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }
}
