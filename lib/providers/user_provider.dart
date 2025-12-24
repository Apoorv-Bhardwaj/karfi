import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user_profile.dart';

// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

class UserProvider with ChangeNotifier {
  UserProfile? _userProfile;
  bool _isLoading = true;
  
  UserProfile? get userProfile => _userProfile;
  bool get isLoading => _isLoading;
  bool get hasProfile => _userProfile != null;
  bool get isGuest => _userProfile?.isGuest ?? false;
  
  // Initialize and load saved profile
  Future<void> initialize() async {
    _isLoading = true;
    notifyListeners();
    
    try {
      final prefs = await SharedPreferences.getInstance();
      final profileJson = prefs.getString('user_profile');
      
      if (profileJson != null) {
        final Map<String, dynamic> data = json.decode(profileJson);
        _userProfile = UserProfile.fromJson(data);
      }
    } catch (e) {
      debugPrint('Error loading user profile: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
  
  // Save profile
  Future<void> saveProfile(UserProfile profile) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('user_profile', json.encode(profile.toJson()));
      _userProfile = profile;
      notifyListeners();
    } catch (e) {
      debugPrint('Error saving user profile: $e');
      rethrow;
    }
  }
  
  // Continue as guest
  Future<void> continueAsGuest() async {
    _userProfile = UserProfile.guest();
    notifyListeners();
  }
  
  // Update profile fields
  Future<void> updateProfile({
    String? fullName,
    String? displayName,
    String? languageCode,
    String? preset,
    String? incomeBand,
    String? focusArea,
  }) async {
    if (_userProfile == null) return;
    
    final updatedProfile = _userProfile!.copyWith(
      fullName: fullName,
      displayName: displayName,
      languageCode: languageCode,
      preset: preset,
      incomeBand: incomeBand,
      focusArea: focusArea,
    );
    
    await saveProfile(updatedProfile);
  }
  
  // Clear profile (logout)
  Future<void> clearProfile() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.remove('user_profile');
      _userProfile = null;
      notifyListeners();
    } catch (e) {
      debugPrint('Error clearing user profile: $e');
    }
  }
}