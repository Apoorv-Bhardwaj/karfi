import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../utils/theme.dart';
import '../../providers/user_provider.dart';



class FocusSelectionScreen extends StatefulWidget {
  const FocusSelectionScreen({super.key});
  
  @override
  State<FocusSelectionScreen> createState() => _FocusSelectionScreenState();
}

class _FocusSelectionScreenState extends State<FocusSelectionScreen> {
  String? _selectedFocus;
  
  void _handleContinue() async {
    if (_selectedFocus != null) {
      await context.read<UserProvider>().updateProfile(
        focusArea: _selectedFocus,
      );
    }
    
    if (mounted) {
      Navigator.pushReplacementNamed(context, '/home');
    }
  }
  
  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final userName = userProvider.userProfile?.greetingName ?? 'there';
    
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),
              
              Text(
                'Great, $userName! 👋',
                style: AppTheme.heading1,
              ),
              
              const SizedBox(height: 12),
              
              Text(
                'Choose your main focus area',
                style: AppTheme.heading3.copyWith(
                  color: AppTheme.textSecondary,
                ),
              ),
              
              const SizedBox(height: 8),
              
              Text(
                'We\'ll prioritize relevant simulations for you',
                style: AppTheme.bodyMedium,
              ),
              
              const SizedBox(height: 40),
              
              Expanded(
                child: ListView.builder(
                  itemCount: AppConstants.focusAreas.length,
                  itemBuilder: (context, index) {
                    final focus = AppConstants.focusAreas[index];
                    return _buildFocusCard(
                      id: focus['id'],
                      title: focus['title'],
                      description: focus['description'],
                      icon: focus['icon'],
                      color: focus['color'],
                    );
                  },
                ),
              ),
              
              const SizedBox(height: 24),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: _selectedFocus != null ? _handleContinue : null,
                  child: const Text('Continue to Dashboard'),
                ),
              ),
              
              const SizedBox(height: 12),
              
              SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () {
                    Navigator.pushReplacementNamed(context, '/home');
                  },
                  child: Text(
                    'Skip for now',
                    style: AppTheme.bodyMedium.copyWith(
                      color: AppTheme.textSecondary,
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
  
  Widget _buildFocusCard({
    required String id,
    required String title,
    required String description,
    required IconData icon,
    required Color color,
  }) {
    final isSelected = _selectedFocus == id;
    
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedFocus = id;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: [color.withOpacity(0.15), color.withOpacity(0.05)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : null,
          color: isSelected ? null : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? color : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: color.withOpacity(0.2),
                    blurRadius: 8,
                    offset: const Offset(0, 4),
                  ),
                ]
              : null,
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 32),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTheme.heading3.copyWith(fontSize: 18),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    description,
                    style: AppTheme.bodyMedium,
                  ),
                ],
              ),
            ),
            if (isSelected)
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
                child: const Icon(
                  Icons.check,
                  color: Colors.white,
                  size: 20,
                ),
              ),
          ],
        ),
      ),
    );
  }
}