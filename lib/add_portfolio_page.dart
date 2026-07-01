import 'dart:convert';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:image_picker/image_picker.dart';

class AddPortfolioPage extends StatefulWidget {
  const AddPortfolioPage({super.key});

  @override
  State<AddPortfolioPage> createState() => _AddPortfolioPageState();
}

class _AddPortfolioPageState extends State<AddPortfolioPage> {
  int _currentStep = 1;
  final _formKey = GlobalKey<FormState>();
  bool _hasUnsavedChanges = false;
  final ImagePicker _picker = ImagePicker();

  // State Controllers
  final _nameController = TextEditingController();
  final _titleController = TextEditingController();
  final _headlineController = TextEditingController();
  final _aboutController = TextEditingController();
  final _objectiveController = TextEditingController();
  final _roleController = TextEditingController();
  final _experienceController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _githubUrlController = TextEditingController();
  final _linkedinUrlController = TextEditingController();
  final _twitterUrlController = TextEditingController();

  // State Lists
  String? _profileImagePath;
  String? _coverImagePath;
  final List<String> _languages = [];
  final List<String> _availability = [];
  String _preferredWorkType = 'Remote';
  final List<Map<String, String>> _educationList = [];
  final List<Map<String, String>> _certificationsList = [];
  final List<String> _topSkills = [];
  final List<String> _techStack = [];
  final List<String> _softSkills = [];
  final List<Map<String, String>> _projectsList = [];
  final List<String> _hobbies = [];

  @override
  void initState() {
    super.initState();
    _loadData();
    // Add listeners to detect changes
    for (var controller in [
      _nameController, _titleController, _headlineController, _aboutController,
      _objectiveController, _roleController, _experienceController, _emailController,
      _phoneController, _githubUrlController, _linkedinUrlController, _twitterUrlController
    ]) {
      controller.addListener(() => _hasUnsavedChanges = true);
    }
  }

  Future<void> _loadData() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      _nameController.text = prefs.getString('name') ?? '';
      _titleController.text = prefs.getString('title') ?? '';
      _headlineController.text = prefs.getString('headline') ?? '';
      _aboutController.text = prefs.getString('about') ?? '';
      _objectiveController.text = prefs.getString('objective') ?? '';
      _roleController.text = prefs.getString('current_role') ?? '';
      _experienceController.text = prefs.getString('experience') ?? '';
      _emailController.text = prefs.getString('email') ?? '';
      _phoneController.text = prefs.getString('phone') ?? '';
      _githubUrlController.text = prefs.getString('github_url') ?? '';
      _linkedinUrlController.text = prefs.getString('linkedin_url') ?? '';
      _twitterUrlController.text = prefs.getString('twitter_url') ?? '';
      _preferredWorkType = prefs.getString('work_type') ?? 'Remote';
      _profileImagePath = prefs.getString('profile_image');
      _coverImagePath = prefs.getString('cover_image');

      _languages.clear();
      _languages.addAll(prefs.getStringList('languages') ?? []);
      _availability.clear();
      _availability.addAll(prefs.getStringList('availability') ?? []);
      _topSkills.clear();
      _topSkills.addAll(prefs.getStringList('top_skills') ?? []);
      _techStack.clear();
      _techStack.addAll(prefs.getStringList('tech_stack') ?? []);
      _softSkills.clear();
      _softSkills.addAll(prefs.getStringList('soft_skills') ?? []);
      _hobbies.clear();
      _hobbies.addAll(prefs.getStringList('hobbies') ?? []);

      _educationList.clear();
      final eduJson = prefs.getString('education_list');
      if (eduJson != null) {
        _educationList.addAll(List<Map<String, String>>.from(
          (json.decode(eduJson) as List).map((e) => Map<String, String>.from(e))
        ));
      }

      _certificationsList.clear();
      final certJson = prefs.getString('certifications_list');
      if (certJson != null) {
        _certificationsList.addAll(List<Map<String, String>>.from(
          (json.decode(certJson) as List).map((e) => Map<String, String>.from(e))
        ));
      }

      _projectsList.clear();
      final projJson = prefs.getString('projects_list');
      if (projJson != null) {
        _projectsList.addAll(List<Map<String, String>>.from(
          (json.decode(projJson) as List).map((e) => Map<String, String>.from(e))
        ));
      }
    });
    _hasUnsavedChanges = false;
  }

  Future<void> _saveData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('name', _nameController.text);
    await prefs.setString('title', _titleController.text);
    await prefs.setString('headline', _headlineController.text);
    await prefs.setString('about', _aboutController.text);
    await prefs.setString('objective', _objectiveController.text);
    await prefs.setString('current_role', _roleController.text);
    await prefs.setString('experience', _experienceController.text);
    await prefs.setString('email', _emailController.text);
    await prefs.setString('phone', _phoneController.text);
    await prefs.setString('github_url', _githubUrlController.text);
    await prefs.setString('linkedin_url', _linkedinUrlController.text);
    await prefs.setString('twitter_url', _twitterUrlController.text);
    await prefs.setString('work_type', _preferredWorkType);
    if (_profileImagePath != null) await prefs.setString('profile_image', _profileImagePath!);
    if (_coverImagePath != null) await prefs.setString('cover_image', _coverImagePath!);

    await prefs.setStringList('languages', _languages);
    await prefs.setStringList('availability', _availability);
    await prefs.setStringList('top_skills', _topSkills);
    await prefs.setStringList('tech_stack', _techStack);
    await prefs.setStringList('soft_skills', _softSkills);
    await prefs.setStringList('hobbies', _hobbies);

    await prefs.setString('education_list', json.encode(_educationList));
    await prefs.setString('certifications_list', json.encode(_certificationsList));
    await prefs.setString('projects_list', json.encode(_projectsList));

    setState(() => _hasUnsavedChanges = false);
  }

  Future<void> _pickImage(bool isProfile) async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        if (isProfile) {
          _profileImagePath = image.path;
        } else {
          _coverImagePath = image.path;
        }
        _hasUnsavedChanges = true;
      });
    }
  }

  Future<bool> _onWillPop() async {
    if (!_hasUnsavedChanges) return true;
    final result = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Discard changes?'),
        content: const Text('You have unsaved changes. Do you want to save them before leaving?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Discard')),
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Stay')),
          ElevatedButton(
            onPressed: () async {
              await _saveData();
              if (mounted) Navigator.pop(context, true);
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );
    return result ?? false;
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: !_hasUnsavedChanges,
      onPopInvoked: (didPop) async {
        if (didPop) return;
        final shouldPop = await _onWillPop();
        if (shouldPop && mounted) {
          Navigator.of(context).pop();
        }
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F9FB),
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0.5,
          title: const Text('MyPortfolio', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
          actions: [
            if (_hasUnsavedChanges)
              TextButton.icon(
                onPressed: () async {
                  await _saveData();
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Changes saved successfully!')));
                },
                icon: const Icon(Icons.save),
                label: const Text('Save'),
              ),
            IconButton(icon: const Icon(Icons.notifications_none, color: Colors.black54), onPressed: () {}),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: CircleAvatar(
                radius: 16,
                backgroundColor: Colors.grey.shade200,
                backgroundImage: _profileImagePath != null ? FileImage(File(_profileImagePath!)) : null,
                child: _profileImagePath == null ? const Icon(Icons.person, size: 20, color: Colors.grey) : null,
              ),
            ),
          ],
        ),
        body: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSidebar(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(40),
                child: Center(
                  child: Container(
                    constraints: const BoxConstraints(maxWidth: 800),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade200)),
                    padding: const EdgeInsets.all(40),
                    child: Form(
                      key: _formKey,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          if (_currentStep == 1) _buildProfileStep(),
                          if (_currentStep == 2) _buildAboutStep(),
                          if (_currentStep == 3) _buildProfessionalInfoStep(),
                          if (_currentStep == 4) _buildEducationStep(),
                          if (_currentStep == 5) _buildCertificationsStep(),
                          if (_currentStep == 6) _buildSkillsStep(),
                          if (_currentStep == 7) _buildProjectsStep(),
                          if (_currentStep == 8) _buildContactSocialStep(),
                          if (_currentStep == 9) _buildReviewStep(),
                          const SizedBox(height: 48),
                          _buildNavigationButtons(),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSidebar() {
    return Container(
      width: 280,
      color: Colors.white,
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Create Your Portfolio', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const Text('Fill in your details to build your professional presence.', style: TextStyle(fontSize: 13, color: Colors.black54)),
            const SizedBox(height: 32),
            _buildStepItem(1, 'Profile', 'Basic identity details'),
            _buildStepItem(2, 'About', 'Personal background'),
            _buildStepItem(3, 'Professional Info', 'Career & Availability'),
            _buildStepItem(4, 'Education', 'Academic background'),
            _buildStepItem(5, 'Certifications', 'Licenses & Certs'),
            _buildStepItem(6, 'Skills', 'Tech & Soft skills'),
            _buildStepItem(7, 'Projects', 'Showcase your work'),
            _buildStepItem(8, 'Interests & Contact', 'Socials & Connections'),
            _buildStepItem(9, 'Review', 'Review and publish'),
            const SizedBox(height: 32),
            _buildTipBox(),
          ],
        ),
      ),
    );
  }

  Widget _buildNavigationButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        OutlinedButton(
          onPressed: () {
            if (_currentStep > 1) setState(() => _currentStep--);
            else Navigator.pop(context);
          },
          style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: Text(_currentStep > 1 ? 'Back' : 'Cancel'),
        ),
        ElevatedButton(
          onPressed: () async {
            if (_currentStep < 9) {
              setState(() => _currentStep++);
            } else {
              await _saveData();
              if (mounted) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Portfolio Published Successfully!')));
                Navigator.pop(context); // Go back to dashboard
              }
            }
          },
          style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          child: Row(children: [Text(_currentStep == 9 ? 'Publish' : 'Save & Continue'), const SizedBox(width: 8), const Icon(Icons.arrow_forward, size: 18)]),
        ),
      ],
    );
  }

  Widget _buildProfileStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Profile', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        _buildLabel('Full Name', required: true),
        _buildTextField(controller: _nameController, hint: 'e.g. John Doe'),
        const SizedBox(height: 24),
        _buildLabel('Professional Title', required: true),
        _buildTextField(controller: _titleController, hint: 'e.g. Full Stack Developer'),
        const SizedBox(height: 24),
        _buildLabel('Headline', required: true),
        _buildTextField(controller: _headlineController, hint: 'e.g. Building digital products...'),
        const SizedBox(height: 32),
        Row(
          children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_buildLabel('Profile Picture', required: true), _buildImagePickerBox(true)])),
            const SizedBox(width: 32),
            Expanded(flex: 2, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_buildLabel('Cover Image'), _buildImagePickerBox(false)]))
          ],
        ),
      ],
    );
  }

  Widget _buildImagePickerBox(bool isProfile) {
    final path = isProfile ? _profileImagePath : _coverImagePath;
    final size = isProfile ? 120.0 : double.infinity;
    return InkWell(
      onTap: () => _pickImage(isProfile),
      child: Container(
        height: 120,
        width: size,
        decoration: BoxDecoration(
          color: Colors.grey.shade50,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
          image: path != null ? DecorationImage(image: FileImage(File(path)), fit: BoxFit.cover) : null,
        ),
        child: path == null ? Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(isProfile ? Icons.add_a_photo_outlined : Icons.add_photo_alternate_outlined, color: Colors.black38, size: 30), const SizedBox(height: 8), Text(isProfile ? 'Upload Photo' : 'Upload Cover', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54))]) : null,
      ),
    );
  }

  Widget _buildAboutStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('About', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        _buildLabel('About Me', required: true),
        _buildTextField(controller: _aboutController, hint: 'Describe your professional journey...', maxLines: 6),
        const SizedBox(height: 24),
        _buildLabel('Career Objective', required: true),
        _buildTextField(controller: _objectiveController, hint: 'What are your goals?', maxLines: 3),
        const SizedBox(height: 24),
        _buildLabel('Languages'),
        _buildChipList(_languages, 'Add Language'),
      ],
    );
  }

  Widget _buildProfessionalInfoStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('💼 Professional Information', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        _buildLabel('Current Role', required: true),
        _buildTextField(controller: _roleController, hint: 'e.g. Senior Software Engineer'),
        const SizedBox(height: 24),
        _buildLabel('Years of Experience', required: true),
        _buildTextField(controller: _experienceController, hint: 'e.g. 5+', prefixIcon: Icons.history_rounded),
        const SizedBox(height: 24),
        _buildLabel('Availability', required: true),
        Wrap(spacing: 12, children: ['Freelance', 'Full-time', 'Internship'].map((e) => _buildSelectionChip(e, _availability)).toList()),
        const SizedBox(height: 32),
        _buildLabel('Preferred Work Type', required: true),
        Row(children: ['Remote', 'Hybrid', 'On-site'].map((e) => _buildRadioOption(e, Icons.work_outline)).toList()),
      ],
    );
  }

  Widget _buildEducationStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('🎓 Education', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        ..._educationList.map((edu) => _buildItemCard(edu['degree']!, edu['university']!, () => setState(() => _educationList.remove(edu)))),
        const SizedBox(height: 16),
        InkWell(
          onTap: _showAddEducationDialog,
          child: const Text('+ Add new education', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildCertificationsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('📜 Certifications', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        ..._certificationsList.map((cert) => _buildItemCard(cert['name']!, cert['org']!, () => setState(() => _certificationsList.remove(cert)))),
        const SizedBox(height: 16),
        InkWell(
          onTap: _showAddCertificationDialog,
          child: const Text('+ Add new certification', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildSkillsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('🛠 Skills Overview', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        _buildLabel('Top Skills', required: true),
        _buildChipList(_topSkills, 'Add Top Skill'),
        const SizedBox(height: 24),
        _buildLabel('Tech Stack', required: true),
        _buildChipList(_techStack, 'Add Technology'),
        const SizedBox(height: 24),
        _buildLabel('Soft Skills'),
        _buildChipList(_softSkills, 'Add Soft Skill'),
      ],
    );
  }

  Widget _buildProjectsStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('🚀 Projects', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        ..._projectsList.map((proj) => _buildProjectCard(proj, () => setState(() => _projectsList.remove(proj)))),
        const SizedBox(height: 16),
        InkWell(
          onTap: _showAddProjectDialog,
          child: const Text('+ Add new project', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }

  Widget _buildProjectCard(Map<String, String> proj, VoidCallback onDelete) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            if (proj['image'] != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.file(File(proj['image']!), width: 100, height: 60, fit: BoxFit.cover),
              ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(proj['title']!, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  Text(proj['description']!, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.black54)),
                ],
              ),
            ),
            IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: onDelete),
          ],
        ),
      ),
    );
  }

  Widget _buildContactSocialStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('📞 Contact & Socials', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_buildLabel('Email', required: true), _buildTextField(controller: _emailController, hint: 'email@example.com', prefixIcon: Icons.email_outlined)])), const SizedBox(width: 24), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_buildLabel('Phone'), _buildTextField(controller: _phoneController, hint: '+1 234...', prefixIcon: Icons.phone_outlined)]))]),
        const SizedBox(height: 24),
        _buildLabel('Social Links', required: true),
        _buildTextField(controller: _githubUrlController, hint: 'GitHub Profile URL', prefixIcon: Icons.code),
        const SizedBox(height: 16),
        _buildTextField(controller: _linkedinUrlController, hint: 'LinkedIn Profile URL', prefixIcon: Icons.link),
        const SizedBox(height: 16),
        _buildTextField(controller: _twitterUrlController, hint: 'X Profile URL', prefixIcon: Icons.alternate_email),
        const SizedBox(height: 32),
        _buildLabel('Resume', required: true),
        _buildUploadBox(Icons.picture_as_pdf_outlined, 'Upload Resume (PDF)', double.infinity, 100),
        const SizedBox(height: 32),
        _buildLabel('Hobbies'),
        _buildChipList(_hobbies, 'Add Hobby'),
      ],
    );
  }

  Widget _buildReviewStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Review Your Portfolio', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Double check everything before you publish.', style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 32),
        _buildReviewSection('Profile', [
          _buildReviewItem('Full Name', _nameController.text),
          _buildReviewItem('Professional Title', _titleController.text),
          _buildReviewItem('Headline', _headlineController.text),
          const SizedBox(height: 16),
          Row(
            children: [
              if (_profileImagePath != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Profile Image', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                    const SizedBox(height: 8),
                    ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.file(File(_profileImagePath!), width: 80, height: 80, fit: BoxFit.cover)),
                  ],
                ),
              const SizedBox(width: 24),
              if (_coverImagePath != null)
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Cover Image', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12)),
                      const SizedBox(height: 8),
                      ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.file(File(_coverImagePath!), height: 80, width: double.infinity, fit: BoxFit.cover)),
                    ],
                  ),
                ),
            ],
          ),
        ]),
        _buildReviewSection('About', [
          _buildReviewItem('About Me', _aboutController.text),
          _buildReviewItem('Career Objective', _objectiveController.text),
          _buildReviewItem('Languages', _languages.join(', ')),
        ]),
        _buildReviewSection('Professional Information', [
          _buildReviewItem('Current Role', _roleController.text),
          _buildReviewItem('Experience', _experienceController.text),
          _buildReviewItem('Availability', _availability.join(', ')),
          _buildReviewItem('Work Type', _preferredWorkType),
        ]),
        _buildReviewSection('Education', _educationList.map((e) => _buildReviewItem(e['degree']!, "${e['university']} (${e['year']})")).toList()),
        _buildReviewSection('Certifications', _certificationsList.map((proj) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              if (proj['image'] != null)
                ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.file(File(proj['image']!), width: 60, height: 40, fit: BoxFit.cover)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(proj['name']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(proj['org']!, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    Text("Date: ${proj['date']} | Credential: ${proj['url']}", style: const TextStyle(fontSize: 11, color: Colors.blue)),
                  ],
                ),
              ),
            ],
          ),
        )).toList()),
        _buildReviewSection('Skills', [
          _buildReviewItem('Top Skills', _topSkills.join(', ')),
          _buildReviewItem('Tech Stack', _techStack.join(', ')),
          _buildReviewItem('Soft Skills', _softSkills.join(', ')),
        ]),
        _buildReviewSection('Projects', _projectsList.map((proj) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              if (proj['image'] != null)
                ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.file(File(proj['image']!), width: 60, height: 40, fit: BoxFit.cover)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(proj['title']!, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(proj['description']!, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                    Text("Links: ${proj['link']} | ${proj['github']}", style: const TextStyle(fontSize: 11, color: Colors.blue)),
                  ],
                ),
              ),
            ],
          ),
        )).toList()),
        _buildReviewSection('Contact & Socials', [
          _buildReviewItem('Email', _emailController.text),
          _buildReviewItem('Phone', _phoneController.text),
          _buildReviewItem('GitHub', _githubUrlController.text),
          _buildReviewItem('LinkedIn', _linkedinUrlController.text),
          _buildReviewItem('X', _twitterUrlController.text),
          _buildReviewItem('Hobbies', _hobbies.join(', ')),
        ]),
      ],
    );
  }

  String certTitle(Map<String, String> c) => c['name'] ?? '';
  String certSubtitle(Map<String, String> c) => "${c['org']} (${c['date']})";

  Widget _buildReviewSection(String title, List<Widget> children) {
    if (children.isEmpty) return const SizedBox.shrink();
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 24),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.grey.shade50,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.deepPurple,
            ),
          ),
          const SizedBox(height: 16),
          ...children,
        ],
      ),
    );
  }

  Widget _buildReviewItem(String label, String value) {
    if (value.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
              color: Colors.black54,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 14, color: Colors.black87),
          ),
        ],
      ),
    );
  }

  // --- HELPER METHODS ---

  Widget _buildItemCard(String title, String subtitle, VoidCallback onDelete) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: IconButton(icon: const Icon(Icons.delete, color: Colors.red), onPressed: onDelete),
      ),
    );
  }

  void _showAddEducationDialog() {
    final degreeCtrl = TextEditingController();
    final univCtrl = TextEditingController();
    final yearCtrl = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Education'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(controller: degreeCtrl, decoration: const InputDecoration(hintText: 'Degree')),
            TextField(controller: univCtrl, decoration: const InputDecoration(hintText: 'University')),
            TextField(controller: yearCtrl, decoration: const InputDecoration(hintText: 'Graduation Year')),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          ElevatedButton(onPressed: () {
            if (degreeCtrl.text.isNotEmpty && univCtrl.text.isNotEmpty) {
              setState(() {
                _educationList.add({'degree': degreeCtrl.text, 'university': univCtrl.text, 'year': yearCtrl.text});
                _hasUnsavedChanges = true;
              });
              Navigator.pop(context);
            }
          }, child: const Text('Add')),
        ],
      ),
    );
  }

  void _showAddCertificationDialog() {
    final nameCtrl = TextEditingController();
    final orgCtrl = TextEditingController();
    final dateCtrl = TextEditingController();
    final urlCtrl = TextEditingController();
    String? pickedCertImage;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Certification'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: nameCtrl, decoration: const InputDecoration(hintText: 'Certificate Name')),
                TextField(controller: orgCtrl, decoration: const InputDecoration(hintText: 'Issuing Organization')),
                TextField(controller: dateCtrl, decoration: const InputDecoration(hintText: 'Date (e.g. Jan 2024)')),
                TextField(controller: urlCtrl, decoration: const InputDecoration(hintText: 'Credential URL')),
                const SizedBox(height: 16),
                InkWell(
                  onTap: () async {
                    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
                    if (image != null) {
                      setDialogState(() => pickedCertImage = image.path);
                    }
                  },
                  child: Container(
                    height: 100,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                      image: pickedCertImage != null ? DecorationImage(image: FileImage(File(pickedCertImage!)), fit: BoxFit.cover) : null,
                    ),
                    child: pickedCertImage == null ? const Icon(Icons.add_a_photo_outlined, color: Colors.black38) : null,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(onPressed: () {
              if (nameCtrl.text.isNotEmpty) {
                setState(() {
                  final cert = {'name': nameCtrl.text, 'org': orgCtrl.text, 'date': dateCtrl.text, 'url': urlCtrl.text};
                  if (pickedCertImage != null) cert['image'] = pickedCertImage!;
                  _certificationsList.add(cert);
                  _hasUnsavedChanges = true;
                });
                Navigator.pop(context);
              }
            }, child: const Text('Add')),
          ],
        ),
      ),
    );
  }

  void _showAddProjectDialog() {
    final titleCtrl = TextEditingController();
    final descCtrl = TextEditingController();
    final linkCtrl = TextEditingController();
    final gitCtrl = TextEditingController();
    String? pickedProjImage;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: const Text('Add Project'),
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(controller: titleCtrl, decoration: const InputDecoration(hintText: 'Project Title')),
                TextField(controller: descCtrl, decoration: const InputDecoration(hintText: 'Description')),
                TextField(controller: linkCtrl, decoration: const InputDecoration(hintText: 'Project Link')),
                TextField(controller: gitCtrl, decoration: const InputDecoration(hintText: 'GitHub Link')),
                const SizedBox(height: 16),
                InkWell(
                  onTap: () async {
                    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
                    if (image != null) {
                      setDialogState(() => pickedProjImage = image.path);
                    }
                  },
                  child: Container(
                    height: 100,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade50,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade300),
                      image: pickedProjImage != null ? DecorationImage(image: FileImage(File(pickedProjImage!)), fit: BoxFit.cover) : null,
                    ),
                    child: pickedProjImage == null ? const Icon(Icons.add_a_photo_outlined, color: Colors.black38) : null,
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
            ElevatedButton(onPressed: () {
              if (titleCtrl.text.isNotEmpty) {
                setState(() {
                  final proj = {'title': titleCtrl.text, 'description': descCtrl.text, 'link': linkCtrl.text, 'github': gitCtrl.text};
                  if (pickedProjImage != null) proj['image'] = pickedProjImage!;
                  _projectsList.add(proj);
                  _hasUnsavedChanges = true;
                });
                Navigator.pop(context);
              }
            }, child: const Text('Add')),
          ],
        ),
      ),
    );
  }

  Widget _buildLabel(String label, {bool required = false}) => Padding(padding: const EdgeInsets.only(bottom: 8), child: RichText(text: TextSpan(text: label, style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 14), children: [if (required) const TextSpan(text: ' *', style: TextStyle(color: Colors.red))])));

  Widget _buildTextField({TextEditingController? controller, String? hint, int maxLines = 1, IconData? prefixIcon}) => TextFormField(controller: controller, maxLines: maxLines, decoration: InputDecoration(hintText: hint, prefixIcon: prefixIcon != null ? Icon(prefixIcon) : null, border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)), contentPadding: const EdgeInsets.all(16)));

  Widget _buildChipList(List<String> list, String addLabel) => Wrap(spacing: 8, runSpacing: 8, children: [...list.map((e) => Chip(label: Text(e), onDeleted: () => setState(() => list.remove(e)), backgroundColor: Colors.deepPurple.withOpacity(0.1), deleteIconColor: Colors.deepPurple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)))), ActionChip(avatar: const Icon(Icons.add, size: 16, color: Colors.white), label: Text(addLabel), onPressed: () => _showAddSimpleDialog(list, addLabel), backgroundColor: Colors.deepPurple, labelStyle: const TextStyle(color: Colors.white))]);

  void _showAddSimpleDialog(List<String> list, String title) {
    final ctrl = TextEditingController();
    showDialog(context: context, builder: (context) => AlertDialog(title: Text(title), content: TextField(controller: ctrl, autofocus: true), actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')), TextButton(onPressed: () { if (ctrl.text.isNotEmpty) { setState(() { list.add(ctrl.text.trim()); _hasUnsavedChanges = true; }); Navigator.pop(context); } }, child: const Text('Add'))]));
  }

  Widget _buildSelectionChip(String label, List<String> selectedList) {
    bool isSelected = selectedList.contains(label);
    return FilterChip(label: Text(label), selected: isSelected, onSelected: (val) => setState(() { if (val) selectedList.add(label); else selectedList.remove(label); _hasUnsavedChanges = true; }), selectedColor: Colors.deepPurple.withOpacity(0.2), checkmarkColor: Colors.deepPurple, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: isSelected ? Colors.deepPurple : Colors.grey.shade300)));
  }

  Widget _buildRadioOption(String value, IconData icon) {
    bool isSelected = _preferredWorkType == value;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() {
          _preferredWorkType = value;
          _hasUnsavedChanges = true;
        }),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? Colors.deepPurple.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? Colors.deepPurple : Colors.grey.shade300,
              width: isSelected ? 2 : 1,
            ),
          ),
          child: Column(
            children: [
              Icon(
                icon,
                color: isSelected ? Colors.deepPurple : Colors.black54,
              ),
              const SizedBox(height: 8),
              Text(
                value,
                style: TextStyle(
                  color: isSelected ? Colors.deepPurple : Colors.black87,
                  fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildUploadBox(IconData icon, String title, double width, double height, {VoidCallback? onTap}) => InkWell(onTap: onTap, child: Container(width: width, height: height, decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200, style: BorderStyle.solid)), child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: Colors.black38, size: 30), const SizedBox(height: 8), Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54))])));

  Widget _buildStepItem(int step, String title, String subtitle) {
    bool isActive = _currentStep == step;
    return Padding(padding: const EdgeInsets.only(bottom: 24), child: InkWell(onTap: () => setState(() => _currentStep = step), borderRadius: BorderRadius.circular(8), child: Padding(padding: const EdgeInsets.all(8), child: Row(children: [Container(width: 32, height: 32, decoration: BoxDecoration(color: isActive ? Colors.deepPurple : Colors.grey.shade100, shape: BoxShape.circle, border: isActive ? null : Border.all(color: Colors.grey.shade300)), child: Center(child: Text('$step', style: TextStyle(color: isActive ? Colors.white : Colors.black54, fontWeight: FontWeight.bold, fontSize: 12)))), const SizedBox(width: 16), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isActive ? Colors.deepPurple : Colors.black87, fontSize: 14)), Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54))]))]))));
  }

  Widget _buildTipBox() => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.deepPurple.withOpacity(0.05), borderRadius: BorderRadius.circular(12)), child: const Column(children: [Row(children: [Icon(Icons.lightbulb_outline, color: Colors.deepPurple, size: 20), SizedBox(width: 8), Text('Tip', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple))]), SizedBox(height: 8), Text('A complete portfolio gets more views and better opportunities.', style: TextStyle(fontSize: 12, color: Colors.black87))]));
}
