import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'add_portfolio_page.dart';
import 'add_certification_page.dart';

class ManagePortfolioPage extends StatefulWidget {
  const ManagePortfolioPage({super.key});

  @override
  State<ManagePortfolioPage> createState() => _ManagePortfolioPageState();
}

class _ManagePortfolioPageState extends State<ManagePortfolioPage> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  List<Map<String, String>> _portfolios = [];
  List<Map<String, String>> _certifications = []; // Still mock for now as AddCert doesn't save to Prefs yet
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _loadAllData();
  }

  Future<void> _loadAllData() async {
    setState(() => _isLoading = true);
    final prefs = await SharedPreferences.getInstance();
    
    // Load Portfolios from projects_list
    final projJson = prefs.getString('projects_list');
    if (projJson != null) {
      _portfolios = List<Map<String, String>>.from(
        (json.decode(projJson) as List).map((e) => Map<String, String>.from(e))
      );
    } else {
      _portfolios = [];
    }

    // Mock Certifications for now or load if implemented
    _certifications = [
      {'name': 'Google Cloud Architect', 'org': 'Google Cloud', 'date': 'Jan 2024'},
    ];

    setState(() => _isLoading = false);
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
        title: const Text('Manage Content', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(onPressed: _loadAllData, icon: const Icon(Icons.refresh, color: Colors.deepPurple)),
        ],
        bottom: TabBar(
          controller: _tabController,
          labelColor: Colors.deepPurple,
          unselectedLabelColor: Colors.black54,
          indicatorColor: Colors.deepPurple,
          tabs: const [Tab(text: 'Projects'), Tab(text: 'Certifications')],
        ),
      ),
      body: _isLoading 
        ? const Center(child: CircularProgressIndicator())
        : TabBarView(
            controller: _tabController,
            children: [
              _buildProjectList(),
              _buildCertList(),
            ],
          ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          if (_tabController.index == 0) {
            await Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPortfolioPage()));
          } else {
            await Navigator.push(context, MaterialPageRoute(builder: (context) => const AddCertificationPage()));
          }
          _loadAllData(); // Refresh list after returning
        },
        backgroundColor: Colors.deepPurple,
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildProjectList() {
    if (_portfolios.isEmpty) return _buildEmptyState('No projects added yet.');

    return ListView.separated(
      padding: const EdgeInsets.all(24),
      itemCount: _portfolios.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final proj = _portfolios[index];
        return _buildItemCard(
          title: proj['title']!,
          subtitle: proj['description']!,
          imagePath: proj['image'],
          onEdit: () async {
            await Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPortfolioPage()));
            _loadAllData();
          },
          onDelete: () => _confirmDelete(index, true),
        );
      },
    );
  }

  Widget _buildCertList() {
    if (_certifications.isEmpty) return _buildEmptyState('No certifications added yet.');

    return ListView.separated(
      padding: const EdgeInsets.all(24),
      itemCount: _certifications.length,
      separatorBuilder: (context, index) => const SizedBox(height: 16),
      itemBuilder: (context, index) {
        final cert = _certifications[index];
        return _buildItemCard(
          title: cert['name']!,
          subtitle: cert['org']!,
          onEdit: () {},
          onDelete: () => _confirmDelete(index, false),
        );
      },
    );
  }

  Widget _buildItemCard({required String title, required String subtitle, String? imagePath, required VoidCallback onEdit, required VoidCallback onDelete}) {
    return Container(
      decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade200)),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 60, height: 60,
          decoration: BoxDecoration(
            color: Colors.deepPurple.withOpacity(0.05),
            borderRadius: BorderRadius.circular(12),
            image: imagePath != null ? DecorationImage(image: FileImage(File(imagePath)), fit: BoxFit.cover) : null,
          ),
          child: imagePath == null ? const Icon(Icons.work_outline, color: Colors.deepPurple) : null,
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle, maxLines: 2, overflow: TextOverflow.ellipsis),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconButton(icon: const Icon(Icons.edit_outlined, color: Colors.blue), onPressed: onEdit),
            IconButton(icon: const Icon(Icons.delete_outline, color: Colors.redAccent), onPressed: onDelete),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState(String message) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.folder_open, size: 64, color: Colors.grey[300]),
          const SizedBox(height: 16),
          Text(message, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }

  Future<void> _confirmDelete(int index, bool isProject) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Confirm Delete'),
        content: const Text('Are you sure you want to remove this item?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete', style: TextStyle(color: Colors.red))),
        ],
      ),
    );

    if (result == true) {
      final prefs = await SharedPreferences.getInstance();
      if (isProject) {
        setState(() => _portfolios.removeAt(index));
        await prefs.setString('projects_list', json.encode(_portfolios));
      } else {
        setState(() => _certifications.removeAt(index));
      }
    }
  }
}
