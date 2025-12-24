
// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

class UserProfile {
  final String fullName;
  final String displayName;
  final String languageCode;
  final String preset;
  final String? incomeBand;
  final String? focusArea;
  final bool isGuest;
  final DateTime createdAt;
  
  UserProfile({
    required this.fullName,
    required this.displayName,
    required this.languageCode,
    required this.preset,
    this.incomeBand,
    this.focusArea,
    this.isGuest = false,
    DateTime? createdAt,
  }) : createdAt = createdAt ?? DateTime.now();
  
  // Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'fullName': fullName,
      'displayName': displayName,
      'languageCode': languageCode,
      'preset': preset,
      'incomeBand': incomeBand,
      'focusArea': focusArea,
      'isGuest': isGuest,
      'createdAt': createdAt.toIso8601String(),
    };
  }
  
  // Create from JSON
  factory UserProfile.fromJson(Map<String, dynamic> json) {
    return UserProfile(
      fullName: json['fullName'] ?? '',
      displayName: json['displayName'] ?? '',
      languageCode: json['languageCode'] ?? 'en',
      preset: json['preset'] ?? 'student',
      incomeBand: json['incomeBand'],
      focusArea: json['focusArea'],
      isGuest: json['isGuest'] ?? false,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt']) 
          : DateTime.now(),
    );
  }
  
  // Create guest profile
  factory UserProfile.guest() {
    return UserProfile(
      fullName: 'Guest',
      displayName: 'Guest',
      languageCode: 'en',
      preset: 'student',
      isGuest: true,
    );
  }
  
  // Copy with modifications
  UserProfile copyWith({
    String? fullName,
    String? displayName,
    String? languageCode,
    String? preset,
    String? incomeBand,
    String? focusArea,
    bool? isGuest,
  }) {
    return UserProfile(
      fullName: fullName ?? this.fullName,
      displayName: displayName ?? this.displayName,
      languageCode: languageCode ?? this.languageCode,
      preset: preset ?? this.preset,
      incomeBand: incomeBand ?? this.incomeBand,
      focusArea: focusArea ?? this.focusArea,
      isGuest: isGuest ?? this.isGuest,
      createdAt: createdAt,
    );
  }
  
  String get greetingName => displayName.isNotEmpty ? displayName : fullName;
}