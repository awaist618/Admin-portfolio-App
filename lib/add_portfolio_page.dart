import 'package:flutter/material.dart';

class AddPortfolioPage extends StatefulWidget {
  const AddPortfolioPage({super.key});

  @override
  State<AddPortfolioPage> createState() => _AddPortfolioPageState();
}

class _AddPortfolioPageState extends State<AddPortfolioPage> {
  int _currentStep = 1;
  final _formKey = GlobalKey<FormState>();
  
  // State for Step 1
  String? _profileImagePath;
  
  // State for Step 2
  final List<String> _languages = [];

  // State for Step 3: Professional Information
  final List<String> _availability = [];
  String _preferredWorkType = 'Remote';

  // State for Step 4: Education
  final List<Map<String, String>> _educationList = [];

  // State for Step 5: Skills
  final List<String> _topSkills = [];
  final List<String> _techStack = [];
  final List<String> _softSkills = [];

  // State for Step 6: Projects
  final List<Map<String, String>> _projectsList = [];

  // State for Step 7: Interests & Contact
  final List<String> _hobbies = [];
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          'MyPortfolio',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none, color: Colors.black54),
            onPressed: () {},
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: CircleAvatar(
              radius: 16,
              backgroundColor: Colors.grey.shade200,
              backgroundImage: _profileImagePath != null 
                  ? NetworkImage(_profileImagePath!)
                  : null,
              child: _profileImagePath == null 
                  ? const Icon(Icons.person, size: 20, color: Colors.grey) 
                  : null,
            ),
          ),
        ],
      ),
      body: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Sidebar - Left side
          Container(
            width: 280,
            color: Colors.white,
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Create Your Portfolio',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Fill in your details to build your professional presence.',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                  const SizedBox(height: 32),
                  _buildStepItem(1, 'Profile', 'Basic identity details'),
                  _buildStepItem(2, 'About', 'Personal background'),
                  _buildStepItem(3, 'Professional Info', 'Career & Availability'),
                  _buildStepItem(4, 'Education', 'Academic background'),
                  _buildStepItem(5, 'Skills', 'Tech & Soft skills'),
                  _buildStepItem(6, 'Projects', 'Showcase your work'),
                  _buildStepItem(7, 'Interests & Contact', 'Socials & Connections'),
                  _buildStepItem(8, 'Review', 'Review and publish'),
                  const SizedBox(height: 32),
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.deepPurple.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Column(
                      children: [
                        Row(
                          children: [
                            Icon(Icons.lightbulb_outline, color: Colors.deepPurple, size: 20),
                            SizedBox(width: 8),
                            Text('Tip', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.deepPurple)),
                          ],
                        ),
                        SizedBox(height: 8),
                        Text(
                          'A complete portfolio gets more views and better opportunities.',
                          style: TextStyle(fontSize: 12, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Main Form - Right side
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(40),
              child: Center(
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 800),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: Colors.grey.shade200),
                  ),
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
                        if (_currentStep == 5) _buildSkillsStep(),
                        if (_currentStep == 6) _buildProjectsStep(),
                        if (_currentStep == 7) _buildContactSocialStep(),
                        
                        const SizedBox(height: 48),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            OutlinedButton(
                              onPressed: () {
                                if (_currentStep > 1) {
                                  setState(() => _currentStep--);
                                } else {
                                  Navigator.pop(context);
                                }
                              },
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: Text(_currentStep > 1 ? 'Back' : 'Cancel'),
                            ),
                            ElevatedButton(
                              onPressed: () {
                                if (_currentStep < 8) {
                                  setState(() => _currentStep++);
                                }
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.deepPurple,
                                foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: Row(
                                children: [
                                  Text(_currentStep == 8 ? 'Finish' : 'Save & Continue'),
                                  const SizedBox(width: 8),
                                  const Icon(Icons.arrow_forward, size: 18),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --- STEPS ---

  Widget _buildProfileStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Profile', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        const Text('Tell us about yourself', style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 32),
        _buildLabel('Full Name', required: true),
        _buildTextField(hint: 'e.g. John Doe'),
        const SizedBox(height: 24),
        _buildLabel('Professional Title', required: true),
        _buildTextField(hint: 'e.g. Full Stack Developer'),
        _buildHelpText('Your current role or what you do best.'),
        const SizedBox(height: 24),
        _buildLabel('Headline', required: true),
        _buildTextField(hint: 'e.g. Building digital products, brands, and experiences.'),
        const SizedBox(height: 32),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Profile Picture', required: true),
                  _buildUploadBox(Icons.add_a_photo_outlined, 'Upload Photo', 120, 120),
                ],
              ),
            ),
            const SizedBox(width: 32),
            Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Cover Image'),
                  _buildUploadBox(Icons.add_photo_alternate_outlined, 'Upload Cover Image', double.infinity, 120),
                ],
              ),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildAboutStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('About', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        _buildLabel('About Me', required: true),
        _buildTextField(hint: 'Describe your professional journey...', maxLines: 6),
        const SizedBox(height: 24),
        _buildLabel('Career Objective', required: true),
        _buildTextField(hint: 'What are your goals?', maxLines: 3),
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
        _buildTextField(hint: 'e.g. Senior Software Engineer'),
        const SizedBox(height: 24),
        _buildLabel('Years of Experience', required: true),
        _buildTextField(hint: 'e.g. 5+', prefixIcon: Icons.history_rounded),
        const SizedBox(height: 24),
        _buildLabel('Availability (Open to Work)', required: true),
        Wrap(
          spacing: 12,
          children: [
            _buildSelectionChip('Freelance', _availability),
            _buildSelectionChip('Full-time', _availability),
            _buildSelectionChip('Internship', _availability),
          ],
        ),
        const SizedBox(height: 32),
        _buildLabel('Preferred Work Type', required: true),
        Row(
          children: [
            _buildRadioOption('Remote', Icons.home_work_outlined),
            const SizedBox(width: 16),
            _buildRadioOption('Hybrid', Icons.business_center_outlined),
            const SizedBox(width: 16),
            _buildRadioOption('On-site', Icons.business_outlined),
          ],
        ),
      ],
    );
  }

  Widget _buildEducationStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('🎓 Education', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        _buildLabel('Degree', required: true),
        _buildTextField(hint: 'e.g. Bachelor of Computer Science'),
        const SizedBox(height: 24),
        _buildLabel('University / College', required: true),
        _buildTextField(hint: 'e.g. Stanford University', prefixIcon: Icons.school_outlined),
        const SizedBox(height: 24),
        _buildLabel('Graduation Year', required: true),
        _buildTextField(hint: 'e.g. 2022', prefixIcon: Icons.calendar_today_outlined),
        const SizedBox(height: 32),
        const Text('+ Add another education', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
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
        const SizedBox(height: 8),
        const Text('Showcase your best work and technical projects.', style: TextStyle(color: Colors.black54)),
        const SizedBox(height: 32),
        _buildLabel('Project Title', required: true),
        _buildTextField(hint: 'e.g. E-Commerce Dashboard'),
        const SizedBox(height: 24),
        _buildLabel('Description', required: true),
        _buildTextField(hint: 'Explain what the project does and the tech used...', maxLines: 4),
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('Project Link', required: true),
                  _buildTextField(hint: 'Live URL or Download Link', prefixIcon: Icons.launch_rounded),
                ],
              ),
            ),
            const SizedBox(width: 24),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildLabel('GitHub Link', required: true),
                  _buildTextField(hint: 'Source code URL', prefixIcon: Icons.code_rounded),
                ],
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        _buildLabel('Project Image', required: true),
        _buildUploadBox(Icons.add_photo_alternate_outlined, 'Upload Project Screenshot', double.infinity, 150, subtitle: 'Recommended size: 1200x600px'),
        const SizedBox(height: 32),
        const Text('+ Add another project', style: TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildContactSocialStep() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('📞 Contact & Socials', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
        const SizedBox(height: 32),
        Row(
          children: [
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_buildLabel('Email', required: true), _buildTextField(hint: 'email@example.com', prefixIcon: Icons.email_outlined)])),
            const SizedBox(width: 24),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [_buildLabel('Phone'), _buildTextField(hint: '+1 234...', prefixIcon: Icons.phone_outlined)])),
          ],
        ),
        const SizedBox(height: 24),
        _buildLabel('🌐 Social Links', required: true),
        _buildTextField(hint: 'GitHub Profile URL', prefixIcon: Icons.code),
        const SizedBox(height: 16),
        _buildTextField(hint: 'LinkedIn Profile URL', prefixIcon: Icons.link),
        const SizedBox(height: 16),
        _buildTextField(hint: 'X (Twitter) Profile URL', prefixIcon: Icons.alternate_email),
        const SizedBox(height: 32),
        _buildLabel('📄 Resume / CV', required: true),
        _buildUploadBox(Icons.picture_as_pdf_outlined, 'Upload Resume (PDF)', double.infinity, 100, subtitle: 'Max size 5MB'),
        const SizedBox(height: 32),
        _buildLabel('❤️ Hobbies & Interests'),
        _buildChipList(_hobbies, 'Add Hobby'),
      ],
    );
  }

  // --- HELPERS ---

  Widget _buildLabel(String label, {bool required = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: RichText(
        text: TextSpan(
          text: label,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 14),
          children: [if (required) const TextSpan(text: ' *', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold))],
        ),
      ),
    );
  }

  Widget _buildTextField({String? hint, int maxLines = 1, IconData? prefixIcon}) {
    return TextFormField(
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 14),
        prefixIcon: prefixIcon != null ? Icon(prefixIcon, size: 20, color: Colors.black54) : null,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: BorderSide(color: Colors.grey.shade300)),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  Widget _buildChipList(List<String> list, String addLabel) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        ...list.map((item) => Chip(
          label: Text(item),
          onDeleted: () => setState(() => list.remove(item)),
          backgroundColor: Colors.deepPurple.withOpacity(0.1),
          deleteIconColor: Colors.deepPurple,
          labelStyle: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        )),
        ActionChip(
          avatar: const Icon(Icons.add, size: 16, color: Colors.white),
          label: Text(addLabel),
          onPressed: () => _showAddDialog(list, addLabel),
          backgroundColor: Colors.deepPurple,
          labelStyle: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ],
    );
  }

  void _showAddDialog(List<String> list, String title) {
    final TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: TextField(controller: controller, autofocus: true),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(onPressed: () { if (controller.text.isNotEmpty) { setState(() => list.add(controller.text.trim())); Navigator.pop(context); } }, child: const Text('Add')),
        ],
      ),
    );
  }

  Widget _buildSelectionChip(String label, List<String> selectedList) {
    bool isSelected = selectedList.contains(label);
    return FilterChip(
      label: Text(label),
      selected: isSelected,
      onSelected: (bool selected) { setState(() { if (selected) selectedList.add(label); else selectedList.remove(label); }); },
      selectedColor: Colors.deepPurple.withOpacity(0.2),
      checkmarkColor: Colors.deepPurple,
      labelStyle: TextStyle(color: isSelected ? Colors.deepPurple : Colors.black87, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: isSelected ? Colors.deepPurple : Colors.grey.shade300)),
    );
  }

  Widget _buildRadioOption(String value, IconData icon) {
    bool isSelected = _preferredWorkType == value;
    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _preferredWorkType = value),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: isSelected ? Colors.deepPurple.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: isSelected ? Colors.deepPurple : Colors.grey.shade300, width: isSelected ? 2 : 1),
          ),
          child: Column(children: [Icon(icon, color: isSelected ? Colors.deepPurple : Colors.black54), const SizedBox(height: 8), Text(value, style: TextStyle(color: isSelected ? Colors.deepPurple : Colors.black87, fontWeight: isSelected ? FontWeight.bold : FontWeight.normal))]),
        ),
      ),
    );
  }

  Widget _buildUploadBox(IconData icon, String title, double width, double height, {String? subtitle}) {
    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(color: Colors.grey.shade50, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade200, style: BorderStyle.solid)),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: Colors.black38, size: 30), const SizedBox(height: 8), Text(title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.black54)), if (subtitle != null) ...[const SizedBox(height: 4), Text(subtitle, textAlign: TextAlign.center, style: const TextStyle(fontSize: 10, color: Colors.black38))]]),
    );
  }

  Widget _buildHelpText(String text) {
    return Padding(padding: const EdgeInsets.only(top: 8.0), child: Text(text, style: const TextStyle(fontSize: 12, color: Colors.black45)));
  }

  Widget _buildStepItem(int step, String title, String subtitle) {
    bool isActive = _currentStep == step;
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: InkWell(
        onTap: () => setState(() => _currentStep = step),
        borderRadius: BorderRadius.circular(8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
          child: Row(
            children: [
              Container(width: 32, height: 32, decoration: BoxDecoration(color: isActive ? Colors.deepPurple : Colors.grey.shade100, shape: BoxShape.circle, border: isActive ? null : Border.all(color: Colors.grey.shade300)), child: Center(child: Text('$step', style: TextStyle(color: isActive ? Colors.white : Colors.black54, fontWeight: FontWeight.bold, fontSize: 12)))),
              const SizedBox(width: 16),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: TextStyle(fontWeight: FontWeight.bold, color: isActive ? Colors.deepPurple : Colors.black87, fontSize: 14)), Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black54))])),
            ],
          ),
        ),
      ),
    );
  }
}
