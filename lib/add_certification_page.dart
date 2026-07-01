import 'package:flutter/material.dart';

class AddCertificationPage extends StatefulWidget {
  const AddCertificationPage({super.key});

  @override
  State<AddCertificationPage> createState() => _AddCertificationPageState();
}

class _AddCertificationPageState extends State<AddCertificationPage> {
  final _formKey = GlobalKey<FormState>();
  final List<String> _skills = [];
  bool _isFeatured = false;
  bool _isPublic = true;
  
  DateTime? _issueDate;
  DateTime? _expiryDate;

  Future<void> _selectDate(BuildContext context, bool isIssueDate) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null) {
      setState(() {
        if (isIssueDate) {
          _issueDate = picked;
        } else {
          _expiryDate = picked;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Add Certification',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(32.0),
        child: Center(
          child: Container(
            constraints: const BoxConstraints(maxWidth: 900),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 20,
                  offset: const Offset(0, 10),
                ),
              ],
            ),
            padding: const EdgeInsets.all(40),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Certificate Details',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Add your earned certifications to showcase your expertise.',
                    style: TextStyle(color: Colors.black54),
                  ),
                  const SizedBox(height: 32),
                  
                  _buildLabel('Certificate Name', required: true),
                  _buildTextField(hint: 'e.g. Google Cloud Certified Professional Architect'),
                  
                  const SizedBox(height: 24),
                  _buildLabel('Issuing Organization', required: true),
                  _buildTextField(hint: 'e.g. Google Cloud, Coursera, Udemy', prefixIcon: Icons.business_rounded),
                  
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Issue Date', required: true),
                            _buildDatePickerField(
                              text: _issueDate == null 
                                  ? 'Select Date' 
                                  : "${_issueDate!.day}/${_issueDate!.month}/${_issueDate!.year}",
                              onTap: () => _selectDate(context, true),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Expiry Date'),
                            _buildDatePickerField(
                              text: _expiryDate == null 
                                  ? 'Select Date (Optional)' 
                                  : "${_expiryDate!.day}/${_expiryDate!.month}/${_expiryDate!.year}",
                              onTap: () => _selectDate(context, false),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Credential ID'),
                            _buildTextField(hint: 'e.g. ABC-123-XYZ', prefixIcon: Icons.badge_outlined),
                          ],
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _buildLabel('Verification URL'),
                            _buildTextField(hint: 'e.g. https://verify.com/cert', prefixIcon: Icons.link_rounded),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 24),
                  _buildLabel('Description'),
                  _buildTextField(hint: 'Briefly describe what this certification covers...', maxLines: 4),
                  
                  const SizedBox(height: 24),
                  _buildLabel('Skills (Tags)'),
                  _buildSkillChips(),
                  
                  const SizedBox(height: 32),
                  const Divider(),
                  const SizedBox(height: 24),
                  
                  const Text(
                    'Media & Documents',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _buildUploadBox(
                          icon: Icons.image_outlined,
                          title: 'Upload Certificate Image',
                          subtitle: 'JPG, PNG. Max 2MB',
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: _buildUploadBox(
                          icon: Icons.picture_as_pdf_outlined,
                          title: 'Upload PDF',
                          subtitle: 'Credential Document',
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 32),
                  const Divider(),
                  const SizedBox(height: 24),
                  
                  Row(
                    children: [
                      Expanded(
                        child: _buildToggleTile(
                          title: 'Featured',
                          subtitle: 'Showcase on top of profile',
                          value: _isFeatured,
                          onChanged: (val) => setState(() => _isFeatured = val),
                          icon: Icons.star_border_rounded,
                        ),
                      ),
                      const SizedBox(width: 24),
                      Expanded(
                        child: _buildToggleTile(
                          title: 'Visibility',
                          subtitle: _isPublic ? 'Publicly Visible' : 'Private / Hidden',
                          value: _isPublic,
                          onChanged: (val) => setState(() => _isPublic = val),
                          icon: _isPublic ? Icons.public_rounded : Icons.lock_outline_rounded,
                        ),
                      ),
                    ],
                  ),
                  
                  const SizedBox(height: 48),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          // Save logic
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Certification Saved Successfully!')),
                          );
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        elevation: 0,
                      ),
                      child: const Text(
                        'SAVE CERTIFICATION',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, letterSpacing: 1.1),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String label, {bool required = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: RichText(
        text: TextSpan(
          text: label,
          style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 14),
          children: [
            if (required)
              const TextSpan(
                text: ' *',
                style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold),
              ),
          ],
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
        fillColor: const Color(0xFFFBFBFE),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey.shade200),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.deepPurple, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
    );
  }

  Widget _buildDatePickerField({required String text, required VoidCallback onTap}) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: const Color(0xFFFBFBFE),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            const Icon(Icons.calendar_today_rounded, size: 20, color: Colors.black54),
            const SizedBox(width: 12),
            Text(
              text,
              style: TextStyle(
                color: text == 'Select Date' || text == 'Select Date (Optional)' ? Colors.grey.shade400 : Colors.black87,
                fontSize: 14,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSkillChips() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFE),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          ..._skills.map((skill) => Chip(
            label: Text(skill),
            onDeleted: () => setState(() => _skills.remove(skill)),
            backgroundColor: Colors.deepPurple.withOpacity(0.08),
            deleteIconColor: Colors.deepPurple,
            labelStyle: const TextStyle(color: Colors.deepPurple, fontWeight: FontWeight.w600, fontSize: 13),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            side: BorderSide.none,
          )),
          ActionChip(
            label: const Text('Add Skill'),
            onPressed: () => _showAddSkillDialog(),
            avatar: const Icon(Icons.add, size: 16),
            backgroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8), side: BorderSide(color: Colors.grey.shade300)),
          ),
        ],
      ),
    );
  }

  void _showAddSkillDialog() {
    final TextEditingController controller = TextEditingController();
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Skill'),
        content: TextField(controller: controller, autofocus: true, decoration: const InputDecoration(hintText: 'e.g. Flutter')),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          TextButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                setState(() => _skills.add(controller.text.trim()));
                Navigator.pop(context);
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  Widget _buildUploadBox({required IconData icon, required String title, required String subtitle}) {
    return Container(
      height: 120,
      decoration: BoxDecoration(
        color: const Color(0xFFFBFBFE),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade200, style: BorderStyle.solid),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.deepPurple.withOpacity(0.5), size: 32),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 4),
          Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.black45)),
        ],
      ),
    );
  }

  Widget _buildToggleTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: value ? Colors.deepPurple.withOpacity(0.03) : Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: value ? Colors.deepPurple.withOpacity(0.3) : Colors.grey.shade200),
      ),
      child: Row(
        children: [
          Icon(icon, color: value ? Colors.deepPurple : Colors.black45),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
                Text(subtitle, style: const TextStyle(color: Colors.black45, fontSize: 12)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.deepPurple,
          ),
        ],
      ),
    );
  }
}
