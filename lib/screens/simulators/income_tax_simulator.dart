import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../utils/theme.dart';
import '../../models/tax_calculation.dart';

// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

class IncomeTaxSimulator extends StatefulWidget {
  const IncomeTaxSimulator({super.key});
  
  @override
  State<IncomeTaxSimulator> createState() => _IncomeTaxSimulatorState();
}

class _IncomeTaxSimulatorState extends State<IncomeTaxSimulator> with SingleTickerProviderStateMixin
{
  final _formKey = GlobalKey<FormState>();
  final _incomeController = TextEditingController(text: '800000');
  
  String _incomeType = 'salary';
  String _regime = 'new';
  double _section80C = 150000;
  double _section80D = 25000;
  bool _hasHRA = false;
  double _hraAmount = 0;
  bool _showResults = false;
  
  TaxCalculation? _oldRegimeCalc;
  TaxCalculation? _newRegimeCalc;
  
  // Add these with your other member variables
  late AnimationController _chartAnimationController;
  late Animation<double> _chartAnimation;

  @override
  void initState() {
    super.initState();
    _chartAnimationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _chartAnimation = CurvedAnimation(
      parent: _chartAnimationController,
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _chartAnimationController.dispose();
    _incomeController.dispose();
    super.dispose();
  }

  
  //this should create better animations
  void _calculate() {
    if (_formKey.currentState!.validate()) {
      final income = double.tryParse(_incomeController.text) ?? 0;
      
      setState(() {
        _oldRegimeCalc = TaxCalculator.calculateOldRegime(
          grossIncome: income,
          section80C: _section80C,
          section80D: _section80D,
          hra: _hasHRA ? _hraAmount : 0,
        );
        
        _newRegimeCalc = TaxCalculator.calculateNewRegime(
          grossIncome: income,
        );
        
        _showResults = true;
      });
      
      // Trigger chart animation
      _chartAnimationController.forward(from: 0);
    }
  }
    
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('Income Tax Simulator'),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Input Section
            Container(
              padding: const EdgeInsets.all(24),
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(24),
                  bottomRight: Radius.circular(24),
                ),
              ),
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Your Income Details', style: AppTheme.heading2),
                    const SizedBox(height: 8),
                    Text(
                      'Tell us about your income and deductions',
                      style: AppTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    
                    // Annual Income
                    Text('Annual Gross Income *', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _incomeController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: InputDecoration(
                        prefixText: '₹ ',
                        hintText: 'Enter your annual income',
                        suffixIcon: IconButton(
                          icon: const Icon(Icons.info_outline, size: 20),
                          onPressed: () {
                            _showInfoDialog(
                              'Gross Income',
                              'Your total income before any deductions or taxes. Include salary, bonuses, and other income.',
                            );
                          },
                        ),
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your income';
                        }
                        return null;
                      },
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Income Type
                    Text('Income Type', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    _buildIncomeTypeSelector(),
                    
                    const SizedBox(height: 20),
                    
                    // Tax Regime
                    Text('Tax Regime', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    _buildRegimeSelector(),
                    
                    const SizedBox(height: 20),
                    
                    // Deductions (Old Regime Only)
                    if (_regime == 'old') ...[
                      Text('Deductions', style: AppTheme.heading3),
                      const SizedBox(height: 12),
                      
                      // Section 80C
                      _buildDeductionSlider(
                        'Section 80C (PPF, ELSS, etc.)',
                        _section80C,
                        150000,
                        (value) => setState(() => _section80C = value),
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // Section 80D
                      _buildDeductionSlider(
                        'Section 80D (Health Insurance)',
                        _section80D,
                        50000,
                        (value) => setState(() => _section80D = value),
                      ),
                      
                      const SizedBox(height: 12),
                      
                      // HRA
                      CheckboxListTile(
                        title: const Text('I receive HRA'),
                        value: _hasHRA,
                        onChanged: (value) {
                          setState(() {
                            _hasHRA = value ?? false;
                            if (!_hasHRA) _hraAmount = 0;
                          });
                        },
                        contentPadding: EdgeInsets.zero,
                      ),
                      
                      if (_hasHRA) ...[
                        const SizedBox(height: 8),
                        TextFormField(
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Annual HRA Amount',
                            prefixText: '₹ ',
                          ),
                          onChanged: (value) {
                            _hraAmount = double.tryParse(value) ?? 0;
                          },
                        ),
                      ],
                    ],
                    
                    const SizedBox(height: 32),
                    
                    // Calculate Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _calculate,
                        child: const Text('Calculate Tax Impact'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Results Section
            if (_showResults) ...[
              const SizedBox(height: 24),
              _buildResultsSection(),
            ],
          ],
        ),
      ),
    );
  }
  
  Widget _buildIncomeTypeSelector() {
    final types = [
      {'id': 'salary', 'label': 'Salary', 'icon': Icons.work},
      {'id': 'business', 'label': 'Business', 'icon': Icons.business},
      {'id': 'pension', 'label': 'Pension', 'icon': Icons.elderly},
    ];
    
    return Row(
      children: types.map((type) {
        final isSelected = _incomeType == type['id'];
        return Expanded(
          child: GestureDetector(
            onTap: () => setState(() => _incomeType = type['id'] as String),
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.primaryColor : Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300,
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    type['icon'] as IconData,
                    color: isSelected ? Colors.white : AppTheme.textSecondary,
                    size: 24,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    type['label'] as String,
                    style: TextStyle(
                      color: isSelected ? Colors.white : AppTheme.textPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
  
  Widget _buildRegimeSelector() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.grey.shade100,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _regime = 'old'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: _regime == 'old' ? AppTheme.primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'Old Regime',
                      style: TextStyle(
                        color: _regime == 'old' ? Colors.white : AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'With deductions',
                      style: TextStyle(
                        color: _regime == 'old' ? Colors.white70 : AppTheme.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _regime = 'new'),
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  color: _regime == 'new' ? AppTheme.primaryColor : Colors.transparent,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      'New Regime',
                      style: TextStyle(
                        color: _regime == 'new' ? Colors.white : AppTheme.textPrimary,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Lower rates',
                      style: TextStyle(
                        color: _regime == 'new' ? Colors.white70 : AppTheme.textSecondary,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildDeductionSlider(
    String label,
    double value,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(label, style: AppTheme.bodyMedium),
            Text(
              '₹${(value / 1000).toStringAsFixed(0)}k',
              style: AppTheme.bodyLarge.copyWith(
                fontWeight: FontWeight.w600,
                color: AppTheme.primaryColor,
              ),
            ),
          ],
        ),
        Slider(
          value: value,
          min: 0,
          max: max,
          divisions: 10,
          label: '₹${(value / 1000).toStringAsFixed(0)}k',
          onChanged: onChanged,
        ),
      ],
    );
  }
  
  Widget _buildResultsSection() {
    return Padding(
      padding: const EdgeInsets.all(24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Tax Comparison', style: AppTheme.heading2),
          const SizedBox(height: 8),
          Text(
            'See which regime works better for you',
            style: AppTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          
          // Comparison Cards
          _buildRegimeComparisonCard(_oldRegimeCalc!, 'Old Regime', false),
          const SizedBox(height: 16),
          _buildRegimeComparisonCard(_newRegimeCalc!, 'New Regime', true),
          
          const SizedBox(height: 24),
          
          // Recommendation
          _buildRecommendation(),
          
          const SizedBox(height: 24),
          
          // Detailed Breakdown
          Text('Tax Breakdown', style: AppTheme.heading3),
          const SizedBox(height: 12),
          _buildDetailedBreakdown(_regime == 'old' ? _oldRegimeCalc! : _newRegimeCalc!),
          
          const SizedBox(height: 24),
          
          // Visual Chart
          _buildTaxChart(),
        ],
      ),
    );
  }
  
  Widget _buildRegimeComparisonCard(TaxCalculation calc, String regime, bool isNew) {
  final isSelected = (_regime == 'old' && !isNew) || (_regime == 'new' && isNew);
  
  return TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: Duration(milliseconds: 600 + (isNew ? 200 : 0)),
    curve: Curves.easeOutCubic,
    builder: (context, value, child) {
      return Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 30 * (1 - value)),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primaryColor.withOpacity(0.1) : Colors.white,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isSelected ? AppTheme.primaryColor : Colors.grey.shade200,
                width: isSelected ? 2 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: isSelected 
                    ? AppTheme.primaryColor.withOpacity(0.1 * value)
                    : Colors.transparent,
                  blurRadius: 12,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      regime,
                      style: AppTheme.heading3.copyWith(fontSize: 18),
                    ),
                    if (isSelected)
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: 1),
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.elasticOut,
                        builder: (context, badgeValue, child) {
                          return Transform.scale(
                            scale: badgeValue,
                            child: Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: AppTheme.primaryColor,
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'SELECTED',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                _buildInfoRow('Taxable Income', '₹${_formatNumber(calc.taxableIncome)}'),
                _buildInfoRow('Tax Before Rebate', '₹${_formatNumber(calc.taxBeforeRebate)}'),
                if (calc.rebate > 0)
                  _buildInfoRow('Rebate (87A)', '- ₹${_formatNumber(calc.rebate)}', isPositive: true),
                _buildInfoRow('Surcharge', '₹${_formatNumber(calc.surcharge)}'),
                _buildInfoRow('Cess (4%)', '₹${_formatNumber(calc.cess)}'),
                const Divider(height: 24),
                _buildInfoRow(
                  'Total Tax',
                  '₹${_formatNumber(calc.totalTax)}',
                  isLarge: true,
                ),
                _buildInfoRow(
                  'Monthly Tax',
                  '₹${_formatNumber(calc.totalTax / 12)}',
                  isLarge: true,
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppTheme.accentColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Annual Take-Home',
                        style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600),
                      ),
                      TweenAnimationBuilder<double>(
                        tween: Tween(begin: 0, end: calc.takeHome),
                        duration: const Duration(milliseconds: 1500),
                        curve: Curves.easeOutCubic,
                        builder: (context, animValue, child) {
                          return Text(
                            '₹${_formatNumber(animValue)}',
                            style: AppTheme.heading3.copyWith(
                              color: AppTheme.accentColor,
                              fontSize: 18,
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    },
  );
}

  
  Widget _buildRecommendation() {
    final oldTax = _oldRegimeCalc!.totalTax;
    final newTax = _newRegimeCalc!.totalTax;
    final diff = (oldTax - newTax).abs();
    final betterRegime = oldTax < newTax ? 'Old Regime' : 'New Regime';
    final savings = diff;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppTheme.accentColor.withOpacity(0.15),
            AppTheme.accentColor.withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.accentColor),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppTheme.accentColor,
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.lightbulb, color: Colors.white, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Recommendation',
                  style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(
                  '$betterRegime saves you ₹${_formatNumber(savings)} per year',
                  style: AppTheme.heading3.copyWith(
                    color: AppTheme.accentColor,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
  
  Widget _buildDetailedBreakdown(TaxCalculation calc) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        children: [
          _buildBreakdownRow('Gross Income', calc.grossIncome, null),
          if (calc.standardDeduction > 0)
            _buildBreakdownRow('Standard Deduction', calc.standardDeduction, true),
          if (calc.section80C > 0)
            _buildBreakdownRow('Section 80C', calc.section80C, true),
          if (calc.section80D > 0)
            _buildBreakdownRow('Section 80D', calc.section80D, true),
          if (calc.hra > 0)
            _buildBreakdownRow('HRA', calc.hra, true),
          const Divider(),
          _buildBreakdownRow('Taxable Income', calc.taxableIncome, null, isBold: true),
          const SizedBox(height: 12),
          _buildBreakdownRow('Tax (Slab rates)', calc.taxBeforeRebate, false),
          if (calc.rebate > 0)
            _buildBreakdownRow('Rebate (87A)', calc.rebate, true),
          _buildBreakdownRow('Surcharge', calc.surcharge, false),
          _buildBreakdownRow('Cess (4%)', calc.cess, false),
          const Divider(),
          _buildBreakdownRow('Total Tax Payable', calc.totalTax, null, isBold: true),
        ],
      ),
    );
  }
  
  Widget _buildBreakdownRow(String label, double amount, bool? isDeduction, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: AppTheme.bodyMedium.copyWith(
              fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
            ),
          ),
          Text(
            '${isDeduction == true ? '- ' : ''}₹${_formatNumber(amount)}',
            style: AppTheme.bodyLarge.copyWith(
              fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
              color: isDeduction == true ? AppTheme.accentColor : AppTheme.textPrimary,
            ),
          ),
        ],
      ),
    );
  }



///////////////////////////////////////////////////////////////////////

Widget _buildAnimatedProgressBar(
  double takeHome,
  double tax,
  double total,
  Color color,
  double animationProgress,
) {
  final takeHomePercent = total > 0 ? (takeHome / total) : 0.0;
  final taxPercent = total > 0 ? (tax / total) : 0.0;

  return LayoutBuilder(builder: (context, constraints) {
    final maxWidth = constraints.maxWidth;

    double takeWidth = maxWidth * takeHomePercent * animationProgress;
    double taxWidth  = maxWidth * taxPercent * animationProgress;

    // Clamp/scale if tiny rounding pushes us over the container width
    final used = takeWidth + taxWidth;
    if (used > maxWidth) {
      final scale = maxWidth / used;
      takeWidth *= scale;
      taxWidth  *= scale;
    }

    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(
            children: [
              Container(
                height: 40,
                width: maxWidth,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              Row(
                children: [
                  // Take-home bar
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOutCubic,
                    width: takeWidth,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          AppTheme.accentColor,
                          AppTheme.accentColor.withOpacity(0.8),
                        ],
                      ),
                    ),
                  ),
                  // Tax bar
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 800),
                    curve: Curves.easeOutCubic,
                    width: taxWidth,
                    height: 40,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Colors.red.shade400,
                          Colors.red.shade500,
                        ],
                      ),
                    ),
                  ),
                  // If there is remaining space, a flexible spacer avoids overflow
                  if (maxWidth - (takeWidth + taxWidth) > 0)
                    SizedBox(width: maxWidth - (takeWidth + taxWidth)),
                ],
              ),
              // shimmer effect (if you use it)
              if (animationProgress < 1)
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _chartAnimationController,
                    builder: (context, child) {
                      return Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment(-1 + (2 * animationProgress), 0),
                            end: Alignment(1 + (2 * animationProgress), 0),
                            colors: [
                              Colors.transparent,
                              Colors.white.withOpacity(0.3),
                              Colors.transparent,
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        // Percent labels
        TweenAnimationBuilder<double>(
          tween: Tween(begin: 0, end: 1),
          duration: const Duration(milliseconds: 1200),
          curve: Curves.easeOutCubic,
          builder: (context, value, child) {
            return Opacity(
              opacity: value,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('${(takeHomePercent * 100 * value).toStringAsFixed(1)}% Take-home',
                      style: AppTheme.caption),
                  Text('${(taxPercent * 100 * value).toStringAsFixed(1)}% Tax',
                      style: AppTheme.caption),
                ],
              ),
            );
          },
        ),
      ],
    );
  });
}


///////////////////////////////////////////////////////////////

  
Widget _buildTaxChart() {
  final income = double.tryParse(_incomeController.text) ?? 0;
  final oldTax = _oldRegimeCalc!.totalTax;
  final newTax = _newRegimeCalc!.totalTax;
  final oldTakeHome = _oldRegimeCalc!.takeHome;
  final newTakeHome = _newRegimeCalc!.takeHome;
  
  return AnimatedBuilder(
    animation: _chartAnimation,
    builder: (context, child) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                TweenAnimationBuilder<double>(
                  tween: Tween(begin: 0, end: 1),
                  duration: const Duration(milliseconds: 800),
                  curve: Curves.elasticOut,
                  builder: (context, value, child) {
                    return Transform.scale(
                      scale: value,
                      child: const Icon(
                        Icons.bar_chart,
                        color: AppTheme.primaryColor,
                        size: 24,
                      ),
                    );
                  },
                ),
                const SizedBox(width: 8),
                Text('Visual Comparison', style: AppTheme.heading3),
              ],
            ),
            const SizedBox(height: 20),
            
            // Old Regime Bar with Animation
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Old Regime', style: AppTheme.bodyMedium),
                        const SizedBox(height: 8),
                        _buildAnimatedProgressBar(
                          oldTakeHome,
                          oldTax,
                          income,
                          const Color(0xFF8B5CF6),
                          _chartAnimation.value,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            
            const SizedBox(height: 16),
            
            // New Regime Bar with Animation (delayed)
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 600),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Transform.translate(
                    offset: Offset(0, 20 * (1 - value)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('New Regime', style: AppTheme.bodyMedium),
                        const SizedBox(height: 8),
                        _buildAnimatedProgressBar(
                          newTakeHome,
                          newTax,
                          income,
                          AppTheme.primaryColor,
                          _chartAnimation.value,
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
            
            const SizedBox(height: 16),
            
            // Animated Legend
            TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: 1),
              duration: const Duration(milliseconds: 1000),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return Opacity(
                  opacity: value,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      _buildAnimatedLegend('Take-Home', AppTheme.accentColor, value),
                      const SizedBox(width: 16),
                      _buildAnimatedLegend('Tax', Colors.red.shade400, value),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      );
    },
  );
}

Widget _buildAnimatedLegend(String label, Color color, double progress) {
  return TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: const Duration(milliseconds: 600),
    curve: Curves.elasticOut,
    builder: (context, value, child) {
      return Transform.scale(
        scale: value,
        child: Row(
          children: [
            Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(2),
                boxShadow: [
                  BoxShadow(
                    color: color.withOpacity(0.4),
                    blurRadius: 4,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 6),
            Text(label, style: AppTheme.caption),
          ],
        ),
      );
    },
  );
}


  
  Widget _buildProgressBar(double takeHome, double tax, double total, Color color) {
    final takeHomePercent = (takeHome / total) * 100;
    final taxPercent = (tax / total) * 100;
    
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(8),
          child: Stack(
            children: [
              Container(
                height: 40,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              Row(
                children: [
                  Container(
                    width: (MediaQuery.of(context).size.width - 88) * (takeHomePercent / 100),
                    height: 40,
                    color: AppTheme.accentColor,
                  ),
                  Container(
                    width: (MediaQuery.of(context).size.width - 88) * (taxPercent / 100),
                    height: 40,
                    color: Colors.red.shade400,
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 8),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '${takeHomePercent.toStringAsFixed(1)}% Take-home',
              style: AppTheme.caption,
            ),
            Text(
              '${taxPercent.toStringAsFixed(1)}% Tax',
              style: AppTheme.caption,
            ),
          ],
        ),
      ],
    );
  }
  
  Widget _buildLegend(String label, Color color) {
    return Row(
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(2),
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: AppTheme.caption),
      ],
    );
  }
  
  Widget _buildInfoRow(String label, String value, {bool isPositive = false, bool isLarge = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: isLarge ? AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600) : AppTheme.bodyMedium,
          ),
          Text(
            value,
            style: isLarge
                ? AppTheme.heading3.copyWith(fontSize: 18)
                : AppTheme.bodyMedium.copyWith(
                    fontWeight: FontWeight.w600,
                    color: isPositive ? AppTheme.accentColor : AppTheme.textPrimary,
                  ),
          ),
        ],
      ),
    );
  }
  
  String _formatNumber(double number) {
    if (number >= 10000000) {
      return '${(number / 10000000).toStringAsFixed(2)} Cr';
    } else if (number >= 100000) {
      return '${(number / 100000).toStringAsFixed(2)} L';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(1)} k';
    }
    return number.toStringAsFixed(0);
  }
  
  void _showInfoDialog(String title, String content) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(title),
        content: Text(content),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Got it'),
          ),
        ],
      ),
    );
  }
}