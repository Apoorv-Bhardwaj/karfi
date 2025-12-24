import 'package:flutter/material.dart';
// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

class AppConstants {
  // App Info
  static const String appName = 'Karfi';
  static const String appTagline = 'Tax and Subsidy Impacts in Real Time';
  static const String privacyNote = 'Data is safe and stored locally.';
  
  // Supported Languages
  static const List<Map<String, String>> languages = [
    {'code': 'en', 'name': 'English', 'nativeName': 'English'},
    {'code': 'hi', 'name': 'Hindi', 'nativeName': 'हिन्दी'},
    {'code': 'kn', 'name': 'Kannada', 'nativeName': 'ಕನ್ನಡ'},
    {'code': 'te', 'name': 'Telugu', 'nativeName': 'తెలుగు'},
    {'code': 'ta', 'name': 'Tamil', 'nativeName': 'தமிழ்'},
    {'code': 'ml', 'name': 'Malayalam', 'nativeName': 'മലയാളം'},
    {'code': 'mr', 'name': 'Marathi', 'nativeName': 'मराठी'},
    {'code': 'bn', 'name': 'Bengali', 'nativeName': 'বাংলা'},
    {'code': 'gu', 'name': 'Gujarati', 'nativeName': 'ગુજરાતી'},
    {'code': 'pa', 'name': 'Punjabi', 'nativeName': 'ਪੰਜਾਬੀ'},
  ];
  
  // User Presets
  static const List<Map<String, dynamic>> userPresets = [
    {
      'id': 'student',
      'title': 'Student',
      'icon': Icons.school,
      'description': 'Education subsidies & job market',
      'color': Color(0xFF6366F1),
    },
    {
      'id': 'salaried_early',
      'title': 'Salaried (Early Career)',
      'icon': Icons.work_outline,
      'description': 'Income tax & career growth',
      'color': Color(0xFF8B5CF6),
    },
    {
      'id': 'salaried_mid',
      'title': 'Salaried (Mid Career)',
      'icon': Icons.business_center,
      'description': 'Tax optimization & investments',
      'color': Color(0xFFA855F7),
    },
    {
      'id': 'small_business',
      'title': 'Small Business Owner',
      'icon': Icons.storefront,
      'description': 'GST, profits & compliance',
      'color': Color(0xFF10B981),
    },
    {
      'id': 'senior_citizen',
      'title': 'Senior Citizen',
      'icon': Icons.elderly,
      'description': 'Pensions, healthcare & benefits',
      'color': Color(0xFFF59E0B),
    },
    {
      'id': 'farmer',
      'title': 'Farmer',
      'icon': Icons.agriculture,
      'description': 'Subsidies, MSP & support',
      'color': Color(0xFF059669),
    },
    {
      'id': 'merchant',
      'title': 'Merchant/Retailer',
      'icon': Icons.shopping_bag,
      'description': 'Trade, duties & margins',
      'color': Color(0xFFEC4899),
    },
  ];
  
  // Income Bands
  static const List<Map<String, dynamic>> incomeBands = [
    {'id': '0-3', 'label': '₹0 - ₹3 Lakhs', 'range': [0, 300000]},
    {'id': '3-5', 'label': '₹3 - ₹5 Lakhs', 'range': [300000, 500000]},
    {'id': '5-10', 'label': '₹5 - ₹10 Lakhs', 'range': [500000, 1000000]},
    {'id': '10-15', 'label': '₹10 - ₹15 Lakhs', 'range': [1000000, 1500000]},
    {'id': '15-20', 'label': '₹15 - ₹20 Lakhs', 'range': [1500000, 2000000]},
    {'id': '20+', 'label': '₹20+ Lakhs', 'range': [2000000, 99999999]},
    {'id': 'prefer_not', 'label': 'Prefer not to say', 'range': [0, 0]},
  ];
  
  // Focus Areas
  static const List<Map<String, dynamic>> focusAreas = [
    {
      'id': 'budget_household',
      'title': 'Budget & Household',
      'icon': Icons.home,
      'description': 'Daily expenses, taxes, utilities',
      'color': Color(0xFF3B82F6),
    },
    {
      'id': 'small_business',
      'title': 'Small Business',
      'icon': Icons.business,
      'description': 'Costs, margins, compliance',
      'color': Color(0xFF10B981),
    },
    {
      'id': 'farming',
      'title': 'Farming & Agriculture',
      'icon': Icons.grass,
      'description': 'Subsidies, prices, support schemes',
      'color': Color(0xFF059669),
    },
  ];

  // YouTube Videos
  static const List<Map<String, String>> youtubeVideos = [
    {
      'id': 'uKyfuEvMt3w',  // Replace with actual video IDs
      'title': 'Budget 2025 Explained',
      'thumbnail': 'https://img.youtube.com/vi/uKyfuEvMt3w/mqdefault.jpg',
    },
    {
      'id': 'OzBJOa-q1Es',
      'title': 'Income Tax Filing Guide 2025',
      'thumbnail': 'https://img.youtube.com/vi/OzBJOa-q1Es/mqdefault.jpg',
    },
    {
      'id': '_4GZDeSLghY',
      'title': 'Government Schemes Explained',
      'thumbnail': 'https://img.youtube.com/vi/_4GZDeSLghY/mqdefault.jpg',
    },
  ];
}