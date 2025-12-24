import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/translations.dart';
import '../../providers/user_provider.dart';


// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com


class Tr extends StatelessWidget {
  // 1. Rename 'key' to 'translationKey' to avoid conflict with Flutter's Widget key
  final String translationKey; 
  final TextStyle? style;
  final TextAlign? textAlign;
  final int? maxLines;
  final TextOverflow? overflow;
  
  const Tr(
    this.translationKey, { 
    super.key,           
    this.style,
    this.textAlign,
    this.maxLines,
    this.overflow,
  });
  
  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final languageCode = userProvider.userProfile?.languageCode ?? 'en';
    
    // 4. Use the new variable name here
    final translatedText = AppTranslations.get(translationKey, languageCode);
    
    return Text(
      translatedText,
      style: style,
      textAlign: textAlign,
      maxLines: maxLines,
      overflow: overflow,
    );
  }
}

// Extension remains the same (it doesn't conflict because it's on the String class)
extension TranslationExtension on String {
  String tr(BuildContext context) {
    final userProvider = context.read<UserProvider>();
    final languageCode = userProvider.userProfile?.languageCode ?? 'en';
    return AppTranslations.get(this, languageCode);
  }
}