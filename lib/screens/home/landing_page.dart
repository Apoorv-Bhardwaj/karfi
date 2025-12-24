import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/theme.dart';
import '../../utils/constants.dart';
import '../../providers/user_provider.dart';
import '../../utils/translations.dart';
import 'package:url_launcher/url_launcher.dart';

// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

class LandingPage extends StatelessWidget {
  const LandingPage({super.key});
  

  String _getGreetingKey() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'greet_morning';
    if (hour < 17) return 'greet_afternoon';
    return 'greet_evening';
  }

  String _getTranslation(String key, BuildContext context) {
    final userProvider = context.read<UserProvider>();
    final languageCode = userProvider.userProfile?.languageCode ?? 'en';

    return AppTranslations.get(key, languageCode);
  }

  String _getGreeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }
  
  String _getLanguageName(String code) {
    final languages = {
      'en': 'EN',
      'hi': 'हिं',
      'kn': 'ಕನ್ನ',
      'te': 'తెలు',
      'ta': 'தமி',
      'ml': 'മല',
      'mr': 'मरा',
      'bn': 'বাং',
      'gu': 'ગુજ',
      'pa': 'ਪੰਜਾ',
    };
    return languages[code] ?? 'EN';
  }

  // Lightweight placeholder — safe and compiler-friendly.
  void _showLanguageSelector(BuildContext context, UserProvider userProvider) {
    showModalBottomSheet(
      context: context,
      builder: (ctx) {
        final languages = [
          {'code': 'en', 'label': 'English'},
          {'code': 'hi', 'label': 'हिंदी'},
          {'code': 'kn', 'label': 'ಕನ್ನಡ'},
          {'code': 'te', 'label': 'తెలుగు'},
          {'code': 'ta', 'label': 'தமிழ்'},
        ];
        return ListView.separated(
          shrinkWrap: true,
          itemBuilder: (context, index) {
            final lang = languages[index];
            return ListTile(
              title: Text(lang['label'] as String),
              onTap: () async {
                // Update the language in the provider
                await userProvider.updateProfile(languageCode: lang['code'] as String);
                
                // Close the bottom sheet
                if (context.mounted) {
                  Navigator.pop(context);
                  // Optional: Show a snackbar to confirm
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Language updated!'), duration: Duration(seconds: 1)),
                  );
                }
              },
            );
          },
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemCount: languages.length,
        );
      },
    );
  }

  // Placeholder profile editor — opens a dialog.
  void _showProfileEditor(BuildContext context, UserProvider userProvider) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Profile'),
        content: const Text('Profile editor coming soon.'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Close')),
        ],
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();
    final userName = userProvider.userProfile?.greetingName ?? 'Guest';
    final preset = userProvider.userProfile?.preset ?? 'student';
    
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/inside.png',
              width: 32,  // Adjust size to fit your logo's aspect ratio
              height: 32,
              errorBuilder: (context, error, stackTrace) {
                // This shows a backup icon if the image path is wrong
                return const Icon(Icons.analytics_outlined, color: AppTheme.primaryColor);
              },
            ),
            const SizedBox(width: 12),
            const Flexible(
              child: Text(
                'Karfi',
                style: TextStyle(
                  color: AppTheme.textPrimary,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        actions: [
          // Language selector with proper constraints
          Padding(
            padding: const EdgeInsets.only(right: 4),
            child: GestureDetector(
              onTap: () => _showLanguageSelector(context, userProvider),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
                constraints: const BoxConstraints(minWidth: 50, maxWidth: 65),
                decoration: BoxDecoration(
                  color: AppTheme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.language, size: 14, color: AppTheme.primaryColor),
                    const SizedBox(width: 3),
                    Flexible(
                      child: Text(
                        _getLanguageName(userProvider.userProfile?.languageCode ?? 'en'),
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w600,
                          color: AppTheme.primaryColor,
                        ),
                        overflow: TextOverflow.clip,
                        maxLines: 1,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          IconButton(
            icon: const Icon(Icons.person_outline),
            iconSize: 22,
            padding: const EdgeInsets.all(8),
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            onPressed: () => _showProfileEditor(context, userProvider),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header Section
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Tr(
                      _getGreetingKey(), // this is better methinks
                      style: AppTheme.bodyLarge.copyWith(color: AppTheme.textSecondary),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      userName,
                      style: AppTheme.heading1.copyWith(fontSize: 28),
                    ),
                    const SizedBox(height: 20),
                    
                    // Quick stats
                    _buildQuickStats(preset),
                  ],
                ),
              ),
              
              const SizedBox(height: 24),
              
              // News Ticker
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.newspaper, size: 20, color: AppTheme.primaryColor),
                        const SizedBox(width: 8),
                        Tr('policy_updates', style: AppTheme.heading3), // Using Tr widget
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildNewsTicker(context),
                  ],
                ),
              ),

              
              
              const SizedBox(height: 24),
              
              // Fun Facts
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildDidYouKnow(context),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Scenario Cards
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Tr('policy_simulators', style: AppTheme.heading2), // Using Tr widget
                    const SizedBox(height: 8),
                    Tr('see_how_policies', style: AppTheme.bodyMedium), // Using Tr widget
                    const SizedBox(height: 20),
                    _buildScenarioCards(context, preset),
                  ],
                ),
              ),


              const SizedBox(height: 48),  

              

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Learn More', style: AppTheme.heading3),
                        Icon(Icons.play_circle_outline, color: Colors.red, size: 24),
                      ],
                    ),
                    const SizedBox(height: 12),
                    _buildYouTubeVideos(context),

                  _buildFooter(context),
                  const SizedBox(height: 32),
                  ],
                ),
              ),

                            
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }
  Widget _buildFooter(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40.0, horizontal: 24.0),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Made with ',
                style: AppTheme.caption.copyWith(color: AppTheme.textSecondary),
              ),
              const Icon(Icons.favorite, color: Colors.red, size: 14),
              Text(
                ' by Apoorv Bhardwaj',
                style: AppTheme.caption.copyWith(
                  color: AppTheme.textSecondary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            'FOR FINHACK 2025',
            style: AppTheme.caption.copyWith(
              color: AppTheme.textSecondary.withOpacity(0.5),
              fontSize: 10,
              letterSpacing: 2.0,
            ),
          ),
        ],
      ),
    );
  }
  Widget _buildQuickStats(String preset) {
    final stats = _getQuickStatsForPreset(preset);
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final availableWidth = constraints.maxWidth;
        final itemWidth = (availableWidth - (12 * (stats.length - 1))) / stats.length;
        
        return Row(
          children: stats.asMap().entries.map<Widget>((entry) {
            final index = entry.key;
            final stat = entry.value;
            final isLast = index == stats.length - 1;
            
            return SizedBox(
              width: itemWidth,
              child: Container(
                margin: EdgeInsets.only(right: isLast ? 0 : 12),
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      (stat['color'] as Color).withOpacity(0.1),
                      (stat['color'] as Color).withOpacity(0.05),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: (stat['color'] as Color).withOpacity(0.3)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(stat['icon'] as IconData, color: stat['color'] as Color, size: 22),
                    const SizedBox(height: 6),
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Text(
                        stat['value'] as String,
                        style: AppTheme.heading3.copyWith(
                          color: stat['color'] as Color,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      (stat['label'] as String).tr(context),
                      style: AppTheme.caption.copyWith(fontSize: 11),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        );
      },
    );
  }

  
  List<Map<String, dynamic>> _getQuickStatsForPreset(String preset) {
    switch (preset) {
      case 'student':
        return [
          {
            'icon': Icons.school,
            'value': '₹12K',
            'label': 'stat_scholar', // Using the key
            'color': const Color(0xFF6366F1),
          },
          {
            'icon': Icons.trending_down,
            'value': '0%',
            'label': 'stat_tax_lib', // Using the key
            'color': const Color(0xFF10B981),
          },
        ];
      case 'salaried_early':
      case 'salaried_mid':
        return [
          {
            'icon': Icons.account_balance_wallet,
            'value': '₹12.5k',
            'label': 'stat_avg_tax', // Using the key
            'color': const Color(0xFFF59E0B),
          },
          {
            'icon': Icons.savings,
            'value': '₹1.5L',
            'label': 'stat_80c', // Using the key
            'color': const Color(0xFF10B981),
          },
        ];
      case 'small_business':
        return [
          {
            'icon': Icons.business,
            'value': '18%',
            'label': 'stat_gst', // Using the key
            'color': const Color(0xFF10B981),
          },
          {
            'icon': Icons.trending_up,
            'value': '₹8.2k',
            'label': 'stat_comp', // Using the key
            'color': const Color(0xFF6366F1),
          },
        ];
      default:
        return [
          {
            'icon': Icons.pie_chart,
            'value': '8',
            'label': 'policy_simulators', 
            'color': const Color(0xFF6366F1),
          },
          {
            'icon': Icons.speed,
            'value': '30s',
            'label': 'stat_comp',
            'color': const Color(0xFF10B981),
          },
        ];
    }
  }
  
  Widget _buildNewsTicker(BuildContext context) {
    final news = [
      {
        'title': 'news_1_title'.tr(context),
        'time': '4 days ago',
        'source': 'news_1_src'.tr(context),
        'color': const Color(0xFF6366F1),
      },
      {
        'title': 'news_2_title'.tr(context),
        'time': '2 months ago',
        'source': 'news_2_src'.tr(context),
        'color': const Color(0xFF10B981),
      },
  ];
    
    return SizedBox(
      height: 140,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        physics: const BouncingScrollPhysics(),
        itemCount: news.length,
        itemBuilder: (context, index) {
          final item = news[index];
          return Container(
            width: MediaQuery.of(context).size.width * 0.75, 
            margin: const EdgeInsets.only(right: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.grey.shade200),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: item['color'] as Color,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text(
                        item['time'] as String,
                        style: AppTheme.caption.copyWith(fontSize: 10),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Icon(Icons.arrow_forward, size: 14, color: AppTheme.textSecondary),
                  ],
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: Text(
                    item['title'] as String,
                    style: AppTheme.bodyMedium.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.textPrimary,
                      height: 1.3,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item['source'] as String,
                  style: AppTheme.caption.copyWith(fontSize: 11),
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  
  Widget _buildFunFacts(String preset) {
    final facts = _getFunFactsForPreset(preset);
    
    return Column(
      children: facts.take(2).map<Widget>((fact) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                (fact['color'] as Color).withOpacity(0.05),
                (fact['color'] as Color).withOpacity(0.02),
              ],
            ),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: (fact['color'] as Color).withOpacity(0.2)),
          ),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: (fact['color'] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(fact['icon'] as IconData, color: fact['color'] as Color, size: 20),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(top: 2),
                    child: Text(
                      fact['text'] as String,
                      style: AppTheme.bodyMedium.copyWith(
                        color: AppTheme.textPrimary,
                        height: 1.4,
                      ),
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  List<Map<String, dynamic>> _getFunFactsForPreset(String preset) {
    switch (preset) {
      case 'student':
        return [
          {
            'icon': Icons.lightbulb_outline,
            'text': 'Students pay zero income tax under ₹2.5L income',
            'color': const Color(0xFF6366F1),
          },
          {
            'icon': Icons.school,
            'text': 'Education loan interest is 100% tax deductible',
            'color': const Color(0xFF10B981),
          },
        ];
      case 'salaried_early':
      case 'salaried_mid':
        return [
          {
            'icon': Icons.savings,
            'text': 'Section 87A gives ₹12,500 rebate for income ≤ ₹5L',
            'color': const Color(0xFF10B981),
          },
          {
            'icon': Icons.home,
            'text': 'Home loan saves up to ₹3.5L in taxes (principal + interest)',
            'color': const Color(0xFF6366F1),
          },
        ];
      case 'small_business':
        return [
          {
            'icon': Icons.store,
            'text': 'Turnover < ₹40L? You can opt for composition GST at 1%',
            'color': const Color(0xFF10B981),
          },
          {
            'icon': Icons.account_balance,
            'text': 'Presumptive taxation = pay 6-8% of turnover as tax, no books needed',
            'color': const Color(0xFF6366F1),
          },
        ];
      default:
        return [
          {
            'icon': Icons.info_outline,
            'text': 'India has one of the most progressive tax systems globally',
            'color': const Color(0xFF6366F1),
          },
          {
            'icon': Icons.account_balance_wallet,
            'text': 'GST simplified 17 indirect taxes into one unified system',
            'color': const Color(0xFF10B981),
          },
        ];
    }
  }
  
  Widget _buildScenarioCards(BuildContext context, String preset) {
    final scenarios = [
      {
        'id': 'income_tax',
        'title': 'scen_it_title'.tr(context),
        'desc': 'scen_it_desc'.tr(context),
        'image': 'assets/images/income_tax.png',
        'color': const Color(0xFF6366F1),
        'time': '1 min',
        'featured': true,
      },
      {
        'id': 'my_scheme',
        'title': 'Find Government Schemes',
        'desc': 'Discover schemes & benefits for you',
        'image': 'assets/images/flag.png',
        //'icon': Icons.policy,
        'color': const Color(0xFFEC4899),
        'time': '1 min',
        'featured': false,
        'external_url': 'https://www.myscheme.gov.in/find-scheme',
      },
      {
        'id': 'gst',
        'title': 'gst_on_goods'.tr(context),
        'desc': 'calculate_gst'.tr(context),
        'image': 'assets/images/gst.png',

        'color': const Color(0xFF10B981),
        'time': '1 min',
        'featured': false,
      },
      {
        'id': 'import_duty',
        'title': 'Import Duty',
        'desc': 'Customs duty on imported goods',
        'image': 'assets/images/plane.png',
        //'icon': Icons.flight_land,
        'color': const Color(0xFF8B5CF6),
        'time': 'NA',
        'featured': false,
      },
      {
        'id': 'subsidies',
        'title': 'Subsidies',
        'desc': 'LPG, fertilizer & fuel subsidies',
        'image': 'assets/images/subsidy.png',
        //'icon': Icons.agriculture,
        'color': const Color(0xFF059669),
        'time': 'NA',
        'featured': false,
      },
    ];
    
    return Column(
      children: scenarios.map<Widget>((scenario) {
        if (scenario['featured'] == true) {
          return _buildFeaturedCard(context, scenario);
        }
        return _buildRegularCard(context, scenario);
      }).toList(),
    );
  }
    
  Widget _buildFeaturedCard(BuildContext context, Map<String, dynamic> scenario) {
    return GestureDetector(
      onTap: () {
        if (scenario['id'] == 'income_tax') {
          Navigator.pushNamed(context, '/income-tax-simulator');
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 32),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              (scenario['color'] as Color).withOpacity(0.15),
              (scenario['color'] as Color).withOpacity(0.05),
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: scenario['color'] as Color, width: 2),
          boxShadow: [
            BoxShadow(
              color: (scenario['color'] as Color).withOpacity(0.2),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  //padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: scenario['color'] as Color,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.asset(
                      scenario['image'] as String,  // ← NEW
                      width: 48,
                      height: 48,
                      fit: BoxFit.contain,
                      //color: Colors.white,  // Tints the image white
                      //colorBlendMode: BlendMode.srcIn,
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: scenario['color'] as Color,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Text(
                              'FEATURED',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 10,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Icon(
                            Icons.schedule,
                            size: 14,
                            color: scenario['color'] as Color,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            scenario['time'] as String,
                            style: AppTheme.caption.copyWith(
                              color: scenario['color'] as Color,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        scenario['title'] as String,
                        style: AppTheme.heading3.copyWith(fontSize: 18),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              scenario['desc'] as String,
              style: AppTheme.bodyMedium,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      if (scenario['id'] == 'income_tax') {
                        Navigator.pushNamed(context, '/income-tax-simulator');
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: scenario['color'] as Color,
                    ),
                    child: const Text('Simulate Now'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildRegularCard(BuildContext context, Map<String, dynamic> scenario) {
    return GestureDetector(
      onTap: () async {
        // Check if it's an external URL
        if (scenario.containsKey('external_url')) {
          final url = Uri.parse(scenario['external_url'] as String);
          if (await canLaunchUrl(url)) {
            await launchUrl(url, mode: LaunchMode.externalApplication);
          }
        } 
        else if (scenario['id'] == 'gst') {
          Navigator.pushNamed(context, '/gst-simulator');
        }      
        else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('${scenario['title']} - ${'coming_soon'.tr(context)}'),
              backgroundColor: scenario['color'] as Color,
            ),
          );
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 24),
        //padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            Container(
              //padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (scenario['color'] as Color).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: Image.asset(
                  scenario['image'] as String,  // ← NEW
                  width: 60,
                  height: 60,
                  fit: BoxFit.contain,
                  //color: scenario['color'] as Color,  // Tints the image
                  //colorBlendMode: BlendMode.srcIn,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    scenario['title'] as String,
                    style: AppTheme.bodyLarge.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    scenario['desc'] as String,  // ← Changed from 'description' to 'desc'
                    style: AppTheme.caption,
                  ),
                ],
              ),
            ),
            Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: (scenario['color'] as Color).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Text(
                    scenario['time'] as String,
                    style: TextStyle(
                      color: scenario['color'] as Color,
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Icon(
                  Icons.arrow_forward_ios,
                  size: 14,
                  color: AppTheme.textSecondary,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }


  Widget _buildDidYouKnow(BuildContext context) {
    final facts = [
      'fact_1'.tr(context),
      'fact_2'.tr(context),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Tr('did_you_know', 
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 120,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            itemCount: facts.length,
            itemBuilder: (context, index) {
              return Container(
                width: MediaQuery.of(context).size.width * 0.8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.amber.shade50,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: Colors.amber.shade200),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.lightbulb, color: Colors.amber, size: 30),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        facts[index],
                        style: TextStyle(color: Colors.amber.shade900, fontSize: 14),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
  Widget _buildYouTubeVideos(BuildContext context) {
    return SizedBox(
      height: 200,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.zero,
        physics: const BouncingScrollPhysics(),
        itemCount: AppConstants.youtubeVideos.length,
        itemBuilder: (context, index) {
          final video = AppConstants.youtubeVideos[index];
          return GestureDetector(
            onTap: () => _openYouTubeVideo(context, video['id']!),
            child: Container(
              width: 280,
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey.shade200),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Thumbnail with Play Button Overlay
                  Stack(
                    children: [
                      ClipRRect(
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(12),
                        ),
                        child: Image.network(
                          video['thumbnail']!,
                          width: 280,
                          height: 140,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 280,
                              height: 140,
                              color: Colors.grey.shade300,
                              child: const Icon(
                                Icons.play_circle_outline,
                                size: 48,
                                color: Colors.red,
                              ),
                            );
                          },
                        ),
                      ),
                      Positioned.fill(
                        child: Container(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                Colors.black.withOpacity(0.3),
                              ],
                            ),
                          ),
                        ),
                      ),
                      Positioned.fill(
                        child: Center(
                          child: Container(
                            padding: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              color: Colors.red,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.3),
                                  blurRadius: 8,
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.play_arrow,
                              color: Colors.white,
                              size: 32,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                  // Title
                  Padding(
                    padding: const EdgeInsets.all(12),
                    child: Text(
                      video['title']!,
                      style: AppTheme.bodyMedium.copyWith(
                        fontWeight: FontWeight.w600,
                        color: AppTheme.textPrimary,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  void _openYouTubeVideo(BuildContext context, String videoId) async {
    final url = Uri.parse('https://www.youtube.com/watch?v=$videoId');
    
    // Try to open in YouTube app or browser
    try {
      if (await canLaunchUrl(url)) {
        await launchUrl(url, mode: LaunchMode.externalApplication);
      } else {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('Video ID: $videoId\nOpen this in YouTube app'),
              duration: const Duration(seconds: 3),
            ),
          );
        }
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Could not open video. Please check your connection.'),
          ),
        );
      }
    }
  }
}
