import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../utils/theme.dart';
import '../../models/gst_calculation.dart';

// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

class GSTSimulator extends StatefulWidget {
  const GSTSimulator({super.key});
  
  @override
  State<GSTSimulator> createState() => _GSTSimulatorState();
}

class _GSTSimulatorState extends State<GSTSimulator> with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _priceController = TextEditingController(text: '1000');
  
  String _category = 'electronics';
  bool _priceIncludesGST = false;
  double _oldRate = 0.18;
  double _newRate = 0.12;
  double _passThroughFrac = 0.85;
  int _monthlyUnits = 5;
  bool _isRegistered = true;
  bool _showResults = false;
  
  GSTCalculation? _calculation;
  
  late AnimationController _animationController;
  late Animation<double> _animation;
  
  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1500),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.easeOutCubic,
    );
  }
  
  @override
  void dispose() {
    _animationController.dispose();
    _priceController.dispose();
    super.dispose();
  }
  
  void _updateCategoryRate() {
    setState(() {
      _oldRate = GSTCalculator.categoryRates[_category] ?? 0.18;
    });
  }
  
  void _calculate() {
    if (_formKey.currentState!.validate()) {
      final price = double.tryParse(_priceController.text) ?? 0;
      
      setState(() {
        _calculation = GSTCalculator.calculate(
          inputPrice: price,
          priceIncludesGST: _priceIncludesGST,
          oldRate: _oldRate,
          newRate: _newRate,
          passThroughFrac: _passThroughFrac,
          monthlyUnits: _monthlyUnits,
          isRegistered: _isRegistered,
        );
        _showResults = true;
      });
      
      _animationController.forward(from: 0);
    }
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.backgroundColor,
      appBar: AppBar(
        title: const Text('GST Simulator'),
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
                    Text('GST Impact Calculator', style: AppTheme.heading2),
                    const SizedBox(height: 8),
                    Text(
                      'See how GST rate changes affect product prices',
                      style: AppTheme.bodyMedium,
                    ),
                    const SizedBox(height: 24),
                    
                    // Category Selection
                    Text('Product Category *', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    _buildCategorySelector(),
                    
                    const SizedBox(height: 20),
                    
                    // Price Input
                    Text('Base Price *', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    TextFormField(
                      controller: _priceController,
                      keyboardType: TextInputType.number,
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                      decoration: const InputDecoration(
                        prefixText: '₹ ',
                        hintText: 'Enter price',
                      ),
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a price';
                        }
                        return null;
                      },
                    ),
                    
                    const SizedBox(height: 12),
                    
                    // Price Includes GST Toggle
                    SwitchListTile(
                      title: const Text('Price includes GST'),
                      subtitle: const Text('Is GST already included in the above price?'),
                      value: _priceIncludesGST,
                      onChanged: (value) => setState(() => _priceIncludesGST = value),
                      contentPadding: EdgeInsets.zero,
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Old Rate
                    Text('Current GST Rate', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Slider(
                            value: _oldRate,
                            min: 0,
                            max: 0.40,
                            divisions: 8,
                            label: '${(_oldRate * 100).toStringAsFixed(0)}%',
                            onChanged: (value) => setState(() => _oldRate = value),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${(_oldRate * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.primaryColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // New Rate
                    Text('New GST Rate (Scenario)', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Slider(
                            value: _newRate,
                            min: 0,
                            max: 0.40,
                            divisions: 8,
                            label: '${(_newRate * 100).toStringAsFixed(0)}%',
                            onChanged: (value) => setState(() => _newRate = value),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: AppTheme.accentColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${(_newRate * 100).toStringAsFixed(0)}%',
                            style: const TextStyle(
                              fontWeight: FontWeight.bold,
                              color: AppTheme.accentColor,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Pass-through %
                    Text('Pass-through to Consumer', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    Text('What % of tax change reaches consumer?', style: AppTheme.caption),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: Slider(
                            value: _passThroughFrac,
                            min: 0,
                            max: 1,
                            divisions: 20,
                            label: '${(_passThroughFrac * 100).toStringAsFixed(0)}%',
                            onChanged: (value) => setState(() => _passThroughFrac = value),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                          decoration: BoxDecoration(
                            color: Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            '${(_passThroughFrac * 100).toStringAsFixed(0)}%',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: Colors.orange.shade700,
                            ),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 20),
                    
                    // Monthly Units
                    Text('Monthly Consumption', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    Text('How many units per month?', style: AppTheme.caption),
                    const SizedBox(height: 8),
                    _buildConsumptionPresets(),
                    
                    const SizedBox(height: 20),
                    
                    // Seller Type
                    Text('Seller Type', style: AppTheme.bodyLarge.copyWith(fontWeight: FontWeight.w600)),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Expanded(
                          child: _buildSellerTypeCard(
                            'Registered\n(ITC)',
                            Icons.verified,
                            _isRegistered,
                            () => setState(() => _isRegistered = true),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildSellerTypeCard(
                            'Unregistered',
                            Icons.store,
                            !_isRegistered,
                            () => setState(() => _isRegistered = false),
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 32),
                    
                    // Calculate Button
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: _calculate,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppTheme.accentColor,
                        ),
                        child: const Text('Calculate GST Impact'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Results Section
            if (_showResults && _calculation != null) ...[
              const SizedBox(height: 24),
              _buildResultsSection(),
            ],
          ],
        ),
      ),
    );
  }
  
  Widget _buildCategorySelector() {
    final categories = [
      {'id': 'essentials', 'label': 'Essentials', 'rate': 5, 'icon': Icons.shopping_basket},
      {'id': 'electronics', 'label': 'Electronics', 'rate': 18, 'icon': Icons.devices},
      {'id': 'mobiles', 'label': 'Mobiles', 'rate': 18, 'icon': Icons.phone_android},
      {'id': 'medicines', 'label': 'Medicines', 'rate': 5, 'icon': Icons.medical_services},
      {'id': 'luxury', 'label': 'Luxury', 'rate': 28, 'icon': Icons.diamond},
    ];
    
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: categories.map((cat) {
        final isSelected = _category == cat['id'];
        return GestureDetector(
          onTap: () {
            setState(() {
              _category = cat['id'] as String;
            });
            _updateCategoryRate();
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? AppTheme.primaryColor : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300,
                width: isSelected ? 2 : 1,
              ),
            ),
            child: Column(
              children: [
                Icon(
                  cat['icon'] as IconData,
                  color: isSelected ? Colors.white : AppTheme.textSecondary,
                  size: 24,
                ),
                const SizedBox(height: 4),
                Text(
                  cat['label'] as String,
                  style: TextStyle(
                    color: isSelected ? Colors.white : AppTheme.textPrimary,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  '${cat['rate']}%',
                  style: TextStyle(
                    color: isSelected ? Colors.white70 : AppTheme.textSecondary,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }
  
  Widget _buildConsumptionPresets() {
    final presets = [
      {'label': 'Low', 'value': 2},
      {'label': 'Medium', 'value': 5},
      {'label': 'High', 'value': 10},
      {'label': 'Custom', 'value': _monthlyUnits},
    ];
    
    return Row(
      children: presets.map((preset) {
        final isSelected = _monthlyUnits == preset['value'];
        return Expanded(
          child: GestureDetector(
            onTap: () {
              if (preset['label'] == 'Custom') {
                _showCustomUnitsDialog();
              } else {
                setState(() => _monthlyUnits = preset['value'] as int);
              }
            },
            child: Container(
              margin: const EdgeInsets.only(right: 8),
              padding: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: isSelected ? AppTheme.accentColor.withOpacity(0.1) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(
                  color: isSelected ? AppTheme.accentColor : Colors.grey.shade300,
                ),
              ),
              child: Column(
                children: [
                  Text(
                    preset['label'] as String,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isSelected ? AppTheme.accentColor : AppTheme.textSecondary,
                    ),
                  ),
                  Text(
                    '${preset['value']} units',
                    style: TextStyle(
                      fontSize: 10,
                      color: isSelected ? AppTheme.accentColor : AppTheme.textSecondary,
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
  
  Widget _buildSellerTypeCard(String label, IconData icon, bool isSelected, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? AppTheme.primaryColor.withOpacity(0.1) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? AppTheme.primaryColor : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: isSelected ? AppTheme.primaryColor : AppTheme.textSecondary,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              label,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: isSelected ? AppTheme.primaryColor : AppTheme.textPrimary,
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  void _showCustomUnitsDialog() {
    final controller = TextEditingController(text: _monthlyUnits.toString());
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Custom Units'),
        content: TextField(
          controller: controller,
          keyboardType: TextInputType.number,
          decoration: const InputDecoration(
            labelText: 'Monthly units',
            hintText: 'Enter number',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                _monthlyUnits = int.tryParse(controller.text) ?? 5;
              });
              Navigator.pop(context);
            },
            child: const Text('Set'),
          ),
        ],
      ),
    );
  }
  
  Widget _buildResultsSection() {
    final calc = _calculation!;
    
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Opacity(
          opacity: _animation.value,
          child: Transform.translate(
            offset: Offset(0, 20 * (1 - _animation.value)),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Impact Analysis', style: AppTheme.heading2),
                  const SizedBox(height: 20),
                  
                  // Price Comparison Cards
                  Row(
                    children: [
                      Expanded(child: _buildPriceCard('Old Price', calc.priceOld, Colors.orange)),
                      const SizedBox(width: 12),
                      Expanded(child: _buildPriceCard('New Price', calc.priceNew, AppTheme.accentColor)),
                    ],
                  ),
                  
                  const SizedBox(height: 20),
                  
                  // Impact Summary
                  _buildImpactSummary(calc),
                  
                  const SizedBox(height: 20),
                  
                  // Visual Chart
                  _buildComparisonChart(calc),
                  
                  const SizedBox(height: 20),
                  
                  // Detailed Breakdown
                  _buildDetailedBreakdown(calc),
                  
                  const SizedBox(height: 20),
                  
                  // Assumptions
                  _buildAssumptionsPanel(calc),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
  
  Widget _buildPriceCard(String label, double price, Color color) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color),
      ),
      child: Column(
        children: [
          Text(
            label,
            style: AppTheme.bodyMedium.copyWith(color: color),
          ),
          const SizedBox(height: 8),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: price),
            duration: const Duration(milliseconds: 1500),
            curve: Curves.easeOutCubic,
            builder: (context, value, child) {
              return Text(
                '₹${value.toStringAsFixed(2)}',
                style: AppTheme.heading2.copyWith(color: color),
              );
            },
          ),
        ],
      ),
    );
  }
  
  Widget _buildImpactSummary(GSTCalculation calc) {
    final isIncrease = calc.absoluteChange > 0;
    
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            (isIncrease ? Colors.red : AppTheme.accentColor).withOpacity(0.15),
            (isIncrease ? Colors.red : AppTheme.accentColor).withOpacity(0.05),
          ],
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isIncrease ? Colors.red : AppTheme.accentColor),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildImpactStat(
                'Change',
                '${isIncrease ? '+' : ''}₹${calc.absoluteChange.toStringAsFixed(2)}',
                isIncrease ? Colors.red : AppTheme.accentColor,
              ),
              _buildImpactStat(
                'Percentage',
                '${isIncrease ? '+' : ''}${calc.percentChange.toStringAsFixed(2)}%',
                isIncrease ? Colors.red : AppTheme.accentColor,
              ),
            ],
          ),
          const Divider(height: 32),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.calendar_month,
                color: isIncrease ? Colors.red : AppTheme.accentColor,
                size: 24,
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Monthly Impact', style: AppTheme.bodyMedium),
                  Text(
                    '${isIncrease ? '+' : ''}₹${calc.monthlyImpact.toStringAsFixed(2)}',
                    style: AppTheme.heading3.copyWith(
                      color: isIncrease ? Colors.red : AppTheme.accentColor,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
  
  Widget _buildImpactStat(String label, String value, Color color) {
    return Column(
      children: [
        Text(label, style: AppTheme.caption),
        const SizedBox(height: 4),
        Text(
          value,
          style: AppTheme.heading3.copyWith(color: color),
        ),
      ],
    );
  }
  
  Widget _buildComparisonChart(GSTCalculation calc) {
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
        Text('Price Breakdown', style: AppTheme.heading3),
        const SizedBox(height: 20),
        // Old Price Bar
        _buildPriceBar('Current', calc.exPrice, calc.taxOld, Colors.orange),
        const SizedBox(height: 16),
        
        // New Price Bar
        _buildPriceBar('New', calc.exPrice, calc.taxNew, AppTheme.accentColor),
        
        const SizedBox(height: 16),
        
        Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
            _buildLegend('Base Price', Colors.blue),
            const SizedBox(width: 16),
            _buildLegend('GST', Colors.purple),
            ],
        ),
        ],
    ),
    );
    }
    Widget _buildPriceBar(String label, double basePrice, double tax, Color color) {
        final total = basePrice + tax;
        final basePercent = (basePrice / total);
        final taxPercent = (tax / total);
        return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
            Text(label, style: AppTheme.bodyMedium),
            const SizedBox(height: 8),
            Row(
            children: [
                Expanded(
                flex: (basePercent * 100).toInt(),
                child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                    color: Colors.blue,
                    borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(8),
                        bottomLeft: Radius.circular(8),
                    ),
                    ),
                    child: Center(
                    child: Text(
                        '₹${basePrice.toStringAsFixed(0)}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    ),
                ),
                ),
                Expanded(
                flex: (taxPercent * 100).toInt(),
                child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                    color: Colors.purple,
                    borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(8),
                        bottomRight: Radius.circular(8),
                    ),
                    ),
                    child: Center(
                    child: Text(
                        '₹${tax.toStringAsFixed(0)}',
                        style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                    ),
                ),
                ),
            ],
            ),
            const SizedBox(height: 4),
            Text(
            'Total: ₹${total.toStringAsFixed(2)}',
            style: AppTheme.caption.copyWith(fontWeight: FontWeight.w600),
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
    Widget _buildDetailedBreakdown(GSTCalculation calc) {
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
    Text('Detailed Breakdown', style: AppTheme.heading3),
    const SizedBox(height: 16),
    _buildDetailRow('Ex-GST Price', calc.exPrice),
    _buildDetailRow('Old GST (${(_oldRate * 100).toStringAsFixed(0)}%)', calc.taxOld),
    _buildDetailRow('New GST (${(_newRate * 100).toStringAsFixed(0)}%)', calc.taxNew, highlight: true),
    const Divider(),
    _buildDetailRow('Price Change', calc.absoluteChange, isBold: true),
    _buildDetailRow('Monthly Impact ($_monthlyUnits units)', calc.monthlyImpact, isBold: true),
    ],
    ),
    );
    }
    Widget _buildDetailRow(String label, double value, {bool highlight = false, bool isBold = false}) {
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
    '₹${value.toStringAsFixed(2)}',
    style: AppTheme.bodyLarge.copyWith(
    fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
    color: highlight ? AppTheme.accentColor : AppTheme.textPrimary,
    ),
    ),
    ],
    ),
    );
    }
    Widget _buildAssumptionsPanel(GSTCalculation calc) {
    return Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
    color: Colors.blue.shade50,
    borderRadius: BorderRadius.circular(12),
    border: Border.all(color: Colors.blue.shade200),
    ),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
    Row(
    children: [
    Icon(Icons.info_outline, color: Colors.blue.shade700, size: 20),
    const SizedBox(width: 8),
    Text(
    'Assumptions & Notes',
    style: AppTheme.bodyLarge.copyWith(
    fontWeight: FontWeight.w600,
    color: Colors.blue.shade900,
    ),
    ),
    ],
    ),
    const SizedBox(height: 12),
    _buildAssumptionItem('Pass-through: ${(_passThroughFrac * 100).toStringAsFixed(0)}% of tax change reaches consumer'),
    _buildAssumptionItem(calc.businessMarginNote),
    _buildAssumptionItem('Source: GST Council / CBIC rates'),
    _buildAssumptionItem('Note: Actual prices may vary based on market conditions'),
    ],
    ),
    );
    }
    Widget _buildAssumptionItem(String text) {
    return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
        Text('• ', style: TextStyle(color: Colors.blue.shade700)),
        Expanded(
        child: Text(
        text,
        style: AppTheme.caption.copyWith(color: Colors.blue.shade900),
        ),
        ),
        ],
        ),
        );
    }
}
