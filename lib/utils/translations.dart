import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

class AppTranslations {
  static String get(String key, String code) {
    return _translations[code]?[key] ?? _translations['en']?[key] ?? key;
  }

  static final Map<String, Map<String, String>> _translations = {
    'en': {
      'policy_updates': 'Policy Updates',
      'did_you_know': 'Did You Know?',
      'policy_simulators': 'Policy Simulators',
      'see_how_policies': 'See how policies affect your daily life',
      'simulate_now': 'Simulate Now',
      'greet_morning': 'Good morning',
      'greet_afternoon': 'Good afternoon',
      'greet_evening': 'Good evening',
      'news_1_title': 'India rolled out GST 2.0, simplifying GST, opening sectors (like insurance & nuclear), cutting customs duties, and pushing policies to boost investment and business ease',
      'news_1_src': 'GST Council',
      'news_2_title': 'Import Policy for Various Items has been Amended Syncing with Finance Act, 2025',
      'news_2_src': 'Directorate General of Foreign Trade',
      'scen_it_title': 'Income Tax Impact',
      'scen_it_desc': 'See how tax changes affect your take-home',
      'gst_on_goods': 'GST on Goods',
      'calculate_gst': 'Calculate GST impact on purchases',
      'coming_soon': 'Coming Soon!',
      'fact_1': 'India has the world\'s largest postal network.',
      'fact_2': 'The digital rupee (e-Rupee) was launched in 2022.',
      'stat_scholar': 'Central Sector Scheme of Scholarships',
      'stat_tax_lib': 'Tax liability',
      'stat_avg_tax': 'Avg monthly tax',
      'stat_80c': '80C limit',
      'stat_gst': 'GST rate',
      'stat_comp': 'Avg compliance',
    },
    'hi': {
      'policy_updates': 'पॉलिसी अपडेट',
      'did_you_know': 'क्या आप जानते हैं?',
      'policy_simulators': 'पॉलिसी सिमुलेटर',
      'see_how_policies': 'देखें कि नीतियां आपके जीवन को कैसे प्रभावित करती हैं',
      'simulate_now': 'अभी सिम्युलेट करें',
      'greet_morning': 'सुप्रभात',
      'greet_afternoon': 'नमस्कार',
      'greet_evening': 'शुभ संध्या',
      'news_1_title': 'भारत ने जीएसटी 2.0 लागू कर दिया है, जिससे जीएसटी को सरल बनाया गया है, बीमा और परमाणु जैसे क्षेत्रों को खोला गया है, सीमा शुल्क में कटौती की गई है और निवेश और व्यापार को बढ़ावा देने वाली नीतियों को आगे बढ़ाया गया है।',
      'news_1_src': 'जीएसटी परिषद',
      'news_2_title': 'वित्त अधिनियम, 2025 के अनुरूप विभिन्न वस्तुओं की आयात नीति में संशोधन किया गया है।',
      'news_2_src': 'जीएसटी परिषद',
      'scen_it_title': 'आयकर प्रभाव',
      'scen_it_desc': 'देखें कि टैक्स परिवर्तन आपकी कमाई को कैसे प्रभावित करते हैं',
      'gst_on_goods': 'वस्तुओं पर जीएसटी',
      'calculate_gst': 'खरीद पर जीएसटी प्रभाव की गणना करें',
      'coming_soon': 'जल्द आ रहा है!',
      'fact_1': 'भारत के पास दुनिया का सबसे बड़ा डाक नेटवर्क है।',
      'fact_2': 'डिजिटल रुपया (e-Rupee) 2022 में लॉन्च किया गया था।',
      'stat_scholar': 'केंद्रीय क्षेत्र छात्रवृत्ति योजना',
      'stat_tax_lib': 'कर देयता',
      'stat_avg_tax': 'औसत मासिक कर',
      'stat_80c': '80C सीमा',
      'stat_gst': 'GST दर',
      'stat_comp': 'औसत अनुपालन',
    },
    'kn': {
      'policy_updates': 'ನೀತಿ ನವೀಕರಣಗಳು',
      'did_you_know': 'ನಿಮಗೆ ತಿಳಿದಿದೆಯೇ?',
      'policy_simulators': 'ನೀತಿ ಸಿಮ್ಯುಲೇಟರ್‌ಗಳು',
      'see_how_policies': 'ನೀತಿಗಳು ನಿಮ್ಮ ಜೀವನದ ಮೇಲೆ ಹೇಗೆ ಪರಿಣಾಮ ಬೀರುತ್ತವೆ ನೋಡಿ',
      'simulate_now': 'ಈಗಲೇ ಪ್ರಯತ್ನಿಸಿ',
      'greet_morning': 'ಶುಭೋದಯ',
      'greet_afternoon': 'ಶುಭ ಮಧ್ಯಾಹ್ನ',
      'greet_evening': 'ಶುಭ ಸಂಜೆ',
      'news_1_title': 'ಭಾರತವು GST 2.0 ಅನ್ನು ಜಾರಿಗೆ ತಂದಿತು, GST ಅನ್ನು ಸರಳಗೊಳಿಸಿತು, (ವಿಮೆ ಮತ್ತು ಪರಮಾಣು ನಂತಹ) ವಲಯಗಳನ್ನು ತೆರೆಯಿತು, ಕಸ್ಟಮ್ಸ್ ಸುಂಕಗಳನ್ನು ಕಡಿತಗೊಳಿಸಿತು ಮತ್ತು ಹೂಡಿಕೆ ಮತ್ತು ವ್ಯವಹಾರವನ್ನು ಸುಲಭಗೊಳಿಸಲು ನೀತಿಗಳನ್ನು ಮುಂದಿಟ್ಟಿತು.',
      'news_1_src': 'ಹಣಕಾಸು ಸಚಿವಾಲಯ',
      'news_2_title': 'ವಿವಿಧ ವಸ್ತುಗಳ ಆಮದು ನೀತಿಯನ್ನು ತಿದ್ದುಪಡಿ ಮಾಡಲಾಗಿದೆ ಹಣಕಾಸು ಕಾಯ್ದೆ, 2025 ರೊಂದಿಗೆ ಸಮನ್ವಯಗೊಳಿಸುವುದು.',
      'news_2_src': 'GST ಮಂಡಳಿ',
      'scen_it_title': 'ಆದಾಯ ತೆರಿಗೆ ಪ್ರಭಾವ',
      'scen_it_desc': 'ತೆರಿಗೆ ಬದಲಾವಣೆಗಳು ನಿಮ್ಮ ಆದಾಯದ ಮೇಲೆ ಹೇಗೆ ಪರಿಣಾಮ ಬೀರುತ್ತವೆ ನೋಡಿ',
      'gst_on_goods': 'ಸರಕುಗಳ ಮೇಲೆ ಜಿಎಸ್ಟಿ',
      'calculate_gst': 'ಖರೀದಿಯ ಮೇಲೆ ಜಿಎಸ್ಟಿ ಪ್ರಭಾವವನ್ನು ಲೆಕ್ಕ ಹಾಕಿ',
      'coming_soon': 'ಶೀಘ್ರದಲ್ಲೇ ಬರುತ್ತಿದೆ!',
      'fact_1': 'ಭಾರತವು ವಿಶ್ವದ ಅತಿದೊಡ್ಡ ಅಂಚೆ ಜಾಲವನ್ನು ಹೊಂದಿದೆ.',
      'fact_2': 'ಡಿಜಿಟಲ್ ರೂಪಾಯಿಯನ್ನು (e-Rupee) 2022 ರಲ್ಲಿ ಪ್ರಾರಂಭಿಸಲಾಯಿತು.',
      'stat_scholar': 'ಕೇಂದ್ರ ವಲಯದ ವಿದ್ಯಾರ್ಥಿವೇತನ ಯೋಜನೆ',
      'stat_tax_lib': 'ತೆರಿಗೆ ಹೊಣೆಗಾರಿಕೆ',
      'stat_avg_tax': 'ಸರಾಸರಿ ಮಾಸಿಕ ತೆರಿಗೆ',
      'stat_80c': '80C ಮಿತಿ',
      'stat_gst': 'GST ದರ',
      'stat_comp': 'ಸರಾಸರಿ ಅನುಸರಣೆ',
    },
    'te': {
      'policy_updates': 'పాలసీ అప్‌డేట్‌లు',
      'did_you_know': 'మీకు తెలుసా?',
      'policy_simulators': 'పాలసీ సిమ్యులేటర్లు',
      'see_how_policies': 'విధానాలు మీ జీవితాన్ని ఎలా ప్రభావితం చేస్తాయో చూడండి',
      'simulate_now': 'ఇప్పుడే ప్రయత్నించండి',
      'greet_morning': 'శుభోదయం',
      'greet_afternoon': 'శుభ మధ్యాహ్నం',
      'greet_evening': 'శుభ సాయంత్రం',
      'news_1_title': 'భారతదేశం GST 2.0 ని ప్రారంభించింది, GST ని సరళీకృతం చేసింది, రంగాలను (భీమా & అణు వంటివి) తెరిచింది, కస్టమ్స్ సుంకాలను తగ్గించింది మరియు పెట్టుబడి మరియు వ్యాపార సౌలభ్యాన్ని పెంచడానికి విధానాలను ముందుకు తెచ్చింది.',
      'news_1_src': 'ఆర్థిక మంత్రిత్వ శాఖ',
      'news_2_title': 'వివిధ అంశాలకు సంబంధించిన ort పాలసీని సవరించారు. సమకాలీకరణ ఆర్థిక చట్టం, 2025',
      'news_2_src': 'GST కౌన్సిల్',
      'scen_it_title': 'ఆదాయపు పన్ను ప్రభావం',
      'scen_it_desc': 'పన్ను మార్పులు మీ ఆదాయాన్ని ఎలా ప్రభావితం చేస్తాయో చూడండి',
      'gst_on_goods': 'వస్తువులపై GST',
      'calculate_gst': 'కొనుగోళ్లపై GST ప్రభావాన్ని లెక్కించండి',
      'coming_soon': 'త్వరలో వస్తుంది!',
      'fact_1': 'భారతదేశం ప్రపంచంలోనే అతిపెద్ద పోస్టల్ నెట్‌వర్క్‌ను కలిగి ఉంది.',
      'fact_2': 'డిజిటల్ రూపాయి (e-Rupee) 2022లో ప్రారంభించబడింది.',
      'stat_scholar': 'కేంద్ర రంగ స్కాలర్‌షిప్‌ల పథకం',
      'stat_tax_lib': 'పన్ను బాధ్యత',
      'stat_avg_tax': 'సగటు నెలవారీ పన్ను',
      'stat_80c': '80C పరిమితి',
      'stat_gst': 'GST రేటు',
      'stat_comp': 'సగటు సమ్మతి',
    }
  };
}

extension TranslationExtension on String {
  String tr(BuildContext context) {
    final langCode = Provider.of<UserProvider>(context, listen: true).userProfile?.languageCode ?? 'en';
    return AppTranslations.get(this, langCode);
  }
}

class Tr extends StatelessWidget {
  final String translationKey;
  final TextStyle? style;
  const Tr(this.translationKey, {super.key, this.style});

  @override
  Widget build(BuildContext context) {
    return Text(translationKey.tr(context), style: style);
  }
}