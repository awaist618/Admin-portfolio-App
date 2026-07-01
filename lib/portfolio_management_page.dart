import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'add_portfolio_page.dart';
import 'manage_portfolio_page.dart';
import 'admin_login_page.dart';
import 'skills_management_page.dart';
import 'experience_management_page.dart';
import 'messages_page.dart';
import 'views_history_page.dart';

class PortfolioManagementPage extends StatefulWidget {
  const PortfolioManagementPage({super.key});

  @override
  State<PortfolioManagementPage> createState() => _PortfolioManagementPageState();
}

class _PortfolioManagementPageState extends State<PortfolioManagementPage> {
  int _projectCount = 0;
  int _skillCount = 0;
  int _viewCount = 1248; // Mocked for UI, will be dynamic with Firebase
  int _messageCount = 5; // Mocked for UI

  @override
  void initState() {
    super.initState();
    _loadStats();
  }

  Future<void> _loadStats() async {
    setState(() {
      // Show loading indicator or reset while loading if needed
    });
    
    final prefs = await SharedPreferences.getInstance();
    
    // Calculate Project Count
    final projJson = prefs.getString('projects_list');
    int pCount = 0;
    if (projJson != null) {
      pCount = (json.decode(projJson) as List).length;
    }

    // Calculate Skill Count
    final topSkills = prefs.getStringList('top_skills') ?? [];
    final techStack = prefs.getStringList('tech_stack') ?? [];
    final softSkills = prefs.getStringList('soft_skills') ?? [];
    int sCount = topSkills.length + techStack.length + softSkills.length;

    setState(() {
      _projectCount = pCount;
      _skillCount = sCount;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Stats refreshed!'),
        duration: Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        title: const Text('Admin Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.refresh_rounded, color: Colors.deepPurple),
          onPressed: _loadStats,
          tooltip: 'Refresh Stats',
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout_rounded, color: Colors.redAccent),
            onPressed: () => Navigator.pushReplacement(
              context, MaterialPageRoute(builder: (context) => const AdminLoginPage())
            ),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeHeader(),
            const SizedBox(height: 32),
            _buildSummaryStats(),
            const SizedBox(height: 40),
            const Text(
              'Quick Actions',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            _buildActionGrid(context),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeHeader() {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Welcome back, Admin! 👋',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          'Manage your professional presence and website content.',
          style: TextStyle(color: Colors.black54, fontSize: 14),
        ),
      ],
    );
  }

  Widget _buildSummaryStats() {
    return Row(
      children: [
        _buildStatCard('Projects', _projectCount.toString(), Icons.rocket_launch_outlined, Colors.blue),
        const SizedBox(width: 16),
        _buildStatCard('Skills', _skillCount.toString(), Icons.bolt_rounded, Colors.orange),
        const SizedBox(width: 16),
        // Make Views clickable
        Expanded(
          child: InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => const ViewsHistoryPage()));
            },
            borderRadius: BorderRadius.circular(16),
            child: _buildStatCard('Views', _viewCount.toString(), Icons.visibility_outlined, Colors.green, isExpandable: false),
          ),
        ),
        const SizedBox(width: 16),
        _buildStatCard('Messages', _messageCount.toString(), Icons.mail_outline_rounded, Colors.purple),
      ],
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color, {bool isExpandable = true}) {
    final card = Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 16),
          Text(value, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
          Text(label, style: const TextStyle(color: Colors.black54, fontSize: 12)),
        ],
      ),
    );
    
    return isExpandable ? Expanded(child: card) : card;
  }

  Widget _buildActionGrid(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 4,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      childAspectRatio: 1.1,
      children: [
        _buildMenuButton(context, 'Edit Portfolio', Icons.edit_note_rounded, Colors.indigo, () async {
          await Navigator.push(context, MaterialPageRoute(builder: (context) => const AddPortfolioPage()));
          _loadStats();
        }),
        _buildMenuButton(context, 'Manage Content', Icons.grid_view_rounded, Colors.blue, () async {
          await Navigator.push(context, MaterialPageRoute(builder: (context) => const ManagePortfolioPage()));
          _loadStats();
        }),
        _buildMenuButton(context, 'Skills', Icons.psychology_outlined, Colors.orange, () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const SkillsManagementPage()));
        }),
        _buildMenuButton(context, 'Experience', Icons.work_history_outlined, Colors.teal, () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const ExperienceManagementPage()));
        }),
        _buildMenuButton(context, 'Education', Icons.school_outlined, Colors.brown, () {}),
        _buildMenuButton(context, 'Certificates', Icons.verified_outlined, Colors.purple, () {}),
        _buildMenuButton(context, 'Messages', Icons.question_answer_outlined, Colors.pink, () {
          Navigator.push(context, MaterialPageRoute(builder: (context) => const MessagesPage()));
        }),
      ],
    );
  }

  Widget _buildMenuButton(BuildContext context, String label, IconData icon, Color color, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: color, size: 32),
            const SizedBox(height: 12),
            Text(
              label,
              textAlign: TextAlign.center,
              style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
            ),
          ],
        ),
      ),
    );
  }
}
