import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../models/user_profile.dart';
import '../../providers/user_provider.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _fullNameController = TextEditingController();
  final _displayNameController = TextEditingController();
  
  String _selectedLanguage = 'en';
  String _selectedPreset = 'student';
  String? _selectedIncomeBand;
  
  @override
  void dispose() {
    _fullNameController.dispose();
    _displayNameController.dispose();
    super.dispose();
  }
  
  void _handleSignup() async {
    if (_formKey.currentState!.validate()) {
      final profile = UserProfile(
        fullName: _fullNameController.text.trim(),
        displayName: _displayNameController.text.trim().isEmpty
            ? _fullNameController.text.trim()
            : _displayNameController.text.trim(),
        languageCode: _selectedLanguage,
        preset: _selectedPreset,
        incomeBand: _selectedIncomeBand,
      );
      
      await context.read<UserProvider>().saveProfile(profile);
      
      if (mounted) {
        Navigator.pushReplacementNamed(context, '/focus-selection');
      }
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Create Your Profile', style: AppTheme.heading1),
                const SizedBox(height: 8),
                Text(
                  'Quick setup to personalize your experience',
                  style: AppTheme.bodyMedium,
                ),
                
                const SizedBox(height: 32),
                
                // Full Name
                TextFormField(
                  controller: _fullNameController,
                  decoration: const InputDecoration(
                    labelText: 'Full Name *',
                    hintText: 'Enter your full name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your name';
                    }
                    return null;
                  },
                ),
                
                const SizedBox(height: 20),
                
                // Display Name (Optional)
                TextFormField(
                  controller: _displayNameController,
                  decoration: const InputDecoration(
                    labelText: 'Preferred Display Name',
                    hintText: 'What should we call you?',
                    helperText: 'Optional - defaults to full name',
                    prefixIcon: Icon(Icons.badge_outlined),
                  ),
                ),
                
                const SizedBox(height: 20),
                
                // Language Selection
                DropdownButtonFormField<String>(
                  value: _selectedLanguage,
                  decoration: const InputDecoration(
                    labelText: 'Language *',
                    prefixIcon: Icon(Icons.language),
                  ),
                  items: AppConstants.languages.map((lang) {
                    return DropdownMenuItem<String>(
                      value: lang['code'],
                      child: Text('${lang['nativeName']} (${lang['name']})'),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedLanguage = value!;
                    });
                  },
                ),
                
                const SizedBox(height: 24),
                
                // Preset Selector
                Text('Who are you? *', style: AppTheme.heading3),
                const SizedBox(height: 12),
                Text(
                  'This helps us show relevant information',
                  style: AppTheme.caption,
                ),
                const SizedBox(height: 16),
                
                ...AppConstants.userPresets.map((preset) {
                  return _buildPresetCard(
                    id: preset['id'],
                    title: preset['title'],
                    description: preset['description'],
                    icon: preset['icon'],
                    color: preset['color'],
                  );
                }).toList(),
                
                const SizedBox(height: 24),
                
                // Income Band (Optional)
                Text('Annual Income (Optional)', style: AppTheme.heading3),
                const SizedBox(height: 12),
                DropdownButtonFormField<String>(
                  value: _selectedIncomeBand,
                  decoration: const InputDecoration(
                    labelText: 'Select income range',
                    helperText: 'Helps us provide better estimates',
                    prefixIcon: Icon(Icons.account_balance_wallet_outlined),
                  ),
                  items: AppConstants.incomeBands.map((band) {
                    return DropdownMenuItem<String>(
                      value: band['id'],
                      child: Text(band['label']),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      _selectedIncomeBand = value;
                    });
                  },
                ),
                
                const SizedBox(height: 32),
                
                // Privacy Note
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.05),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: AppTheme.primaryColor.withOpacity(0.2),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.privacy_tip_outlined,
                        color: AppTheme.primaryColor,
                        size: 20,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          AppConstants.privacyNote,
                          style: AppTheme.caption.copyWith(
                            color: AppTheme.textPrimary,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                
                const SizedBox(height: 32),
                
                // Continue Button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _handleSignup,
                    child: const Text('Continue'),
                  ),
                ),
                
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
  
  Widget _buildPresetCard({
    required String id,
    required String title,
    required String description,
    required IconData icon,
    required Color color,
  }) {
    final isSelected = _selectedPreset == id;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPreset = id;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? color.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: AppTheme.caption,
                  ),
                ],
              ),
            ),
            if (isSelected)
              Icon(Icons.check_circle, color: color, size: 24),
          ],
        ),
      ),
    );
  }
}