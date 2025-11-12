import 'package:flutter/material.dart';
import '../utils.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Form controllers
  final _firstNameController = TextEditingController(text: 'Mainomugisha');
  final _lastNameController = TextEditingController(text: 'Carol');
  final _dateOfBirthController = TextEditingController(text: '10/27/2026');
  final _mobileNumberController = TextEditingController(text: 'XXXXXXXX XXXX');
  final _emailController = TextEditingController(text: '--@mail.ounf');
  final _regionController = TextEditingController(text: 'Kampala');
  
  String _selectedGender = 'Male';
  bool _isEditing = false;

  Future<void> _selectDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 10, 27),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      setState(() {
        _dateOfBirthController.text = 
            "${picked.month}/${picked.day}/${picked.year}";
      });
    }
  }

  void _saveChanges() {
    setState(() {
      _isEditing = false;
    });
    
    // Show success message
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile updated successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _enableEditing() {
    setState(() {
      _isEditing = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        backgroundColor: AppColors.royalBlue,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          if (!_isEditing)
            IconButton(
              icon: const Icon(Icons.edit),
              onPressed: _enableEditing,
            ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Picture Section
            _buildProfilePicture(),
            const SizedBox(height: 24),
            
            // Basic Details Section
            _buildSectionHeader('Basic Details'),
            _buildTextField(
              label: 'First Name',
              controller: _firstNameController,
              enabled: _isEditing,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              label: 'Last Name',
              controller: _lastNameController,
              enabled: _isEditing,
            ),
            const SizedBox(height: 16),
            _buildDateField(),
            const SizedBox(height: 16),
            _buildGenderField(),
            
            const SizedBox(height: 24),
            
            // Contact Details Section
            _buildSectionHeader('Contact Detail'),
            _buildTextField(
              label: 'Mobile Number',
              controller: _mobileNumberController,
              enabled: _isEditing,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              label: 'Email',
              controller: _emailController,
              enabled: _isEditing,
            ),
            const SizedBox(height: 16),
            _buildTextField(
              label: 'Region',
              controller: _regionController,
              enabled: _isEditing,
            ),
            
            const SizedBox(height: 32),
            
            // Save Changes Button
            if (_isEditing)
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _saveChanges,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.royalBlue,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    'Save Changes',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfilePicture() {
    return Center(
      child: Column(
        children: [
          Container(
            width: 100,
            height: 100,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.lightGray,
              border: Border.all(
                color: AppColors.royalBlue,
                width: 2,
              ),
            ),
            child: const Icon(
              Icons.person,
              size: 50,
              color: AppColors.darkGray,
            ),
          ),
          const SizedBox(height: 8),
          if (_isEditing)
            TextButton(
              onPressed: () {
                // Add photo functionality would go here
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Change photo feature')),
                );
              },
              child: const Text(
                'Change Photo',
                style: TextStyle(
                  color: AppColors.royalBlue,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(
        title,
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.w600,
          color: AppColors.darkGray,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required TextEditingController controller,
    bool enabled = true,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.darkGray,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.darkGray.withOpacity(0.3),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: controller,
            enabled: enabled,
            decoration: const InputDecoration(
              border: InputBorder.none,
              contentPadding: EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
            ),
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDateField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Date of Birth',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.darkGray,
          ),
        ),
        const SizedBox(height: 8),
        Container(
          height: 50,
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.darkGray.withOpacity(0.3),
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: TextField(
            controller: _dateOfBirthController,
            enabled: _isEditing,
            readOnly: true,
            onTap: _isEditing ? _selectDate : null,
            decoration: InputDecoration(
              border: InputBorder.none,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 12,
              ),
              suffixIcon: _isEditing
                  ? const Icon(
                      Icons.calendar_today,
                      color: AppColors.darkGray,
                    )
                  : null,
            ),
            style: const TextStyle(
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildGenderField() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Gender',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            color: AppColors.darkGray,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            Expanded(
              child: _buildGenderOption('Male'),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildGenderOption('Female'),
            ),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderOption(String gender) {
    bool isSelected = _selectedGender == gender;
    
    return GestureDetector(
      onTap: _isEditing
          ? () {
              setState(() {
                _selectedGender = gender;
              });
            }
          : null,
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(
            color: isSelected ? AppColors.royalBlue : AppColors.darkGray.withOpacity(0.3),
          ),
          borderRadius: BorderRadius.circular(8),
          color: isSelected ? AppColors.royalBlue.withOpacity(0.1) : Colors.transparent,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 20,
              height: 20,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected ? AppColors.royalBlue : AppColors.darkGray.withOpacity(0.5),
                  width: 2,
                ),
              ),
              child: isSelected
                  ? Container(
                      margin: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.royalBlue,
                      ),
                    )
                  : null,
            ),
            const SizedBox(width: 8),
            Text(
              gender,
              style: TextStyle(
                fontSize: 16,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected ? AppColors.royalBlue : AppColors.darkGray,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _dateOfBirthController.dispose();
    _mobileNumberController.dispose();
    _emailController.dispose();
    _regionController.dispose();
    super.dispose();
  }
}