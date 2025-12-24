import 'dart:math';

// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

class TaxCalculation {
  final double grossIncome;
  final double standardDeduction;
  final double section80C;
  final double section80D;
  final double hra;
  final double taxableIncome;
  final double taxBeforeRebate;
  final double rebate;
  final double surcharge;
  final double cess;
  final double totalTax;
  final double takeHome;
  
  TaxCalculation({
    required this.grossIncome,
    required this.standardDeduction,
    required this.section80C,
    required this.section80D,
    required this.hra,
    required this.taxableIncome,
    required this.taxBeforeRebate,
    required this.rebate,
    required this.surcharge,
    required this.cess,
    required this.totalTax,
    required this.takeHome,
  });
}

class TaxCalculator {
  // Old Regime Tax Slabs (AY 2024-25)
  static final List<Map<String, dynamic>> oldRegimeSlabs = [
    {'min': 0.0, 'max': 250000.0, 'rate': 0.0},
    {'min': 250000.0, 'max': 500000.0, 'rate': 0.05},
    {'min': 500000.0, 'max': 1000000.0, 'rate': 0.20},
    {'min': 1000000.0, 'max': double.infinity, 'rate': 0.30},
  ];
  
  // New Regime Tax Slabs (AY 2024-25)
  static final List<Map<String, dynamic>> newRegimeSlabs = [
    {'min': 0.0, 'max': 300000.0, 'rate': 0.0},
    {'min': 300000.0, 'max': 600000.0, 'rate': 0.05},
    {'min': 600000.0, 'max': 900000.0, 'rate': 0.10},
    {'min': 900000.0, 'max': 1200000.0, 'rate': 0.15},
    {'min': 1200000.0, 'max': 1500000.0, 'rate': 0.20},
    {'min': 1500000.0, 'max': double.infinity, 'rate': 0.30},
  ];
  
  static TaxCalculation calculateOldRegime({
    required double grossIncome,
    double section80C = 0,
    double section80D = 0,
    double hra = 0,
  }) {
    // Standard deduction for salaried (₹50,000)
    final standardDeduction = 50000.0;
    
    // Calculate deductions
    final total80C = min(section80C, 150000.0).toDouble();
    final total80D = min(section80D, 50000.0).toDouble();
    final totalDeductions = standardDeduction + total80C + total80D + hra;
    
    // Taxable income
    final taxableIncome = max(0.0, grossIncome - totalDeductions).toDouble();
    
    // Calculate tax
    double tax = _calculateTaxFromSlabs(taxableIncome, oldRegimeSlabs);
    
    // Apply Section 87A rebate (₹12,500 if income ≤ ₹5L)
    double rebate = 0;
    if (taxableIncome <= 500000) {
      rebate = min(tax, 12500.0).toDouble();
    }
    
    final taxAfterRebate = max(0.0, tax - rebate).toDouble();
    
    // Calculate surcharge
    final surcharge = _calculateSurcharge(taxableIncome, taxAfterRebate);
    
    // Calculate cess (4% on tax + surcharge)
    final cess = (taxAfterRebate + surcharge) * 0.04;
    
    // Total tax
    final totalTax = taxAfterRebate + surcharge + cess;
    
    // Take home
    final takeHome = grossIncome - totalTax;
    
    return TaxCalculation(
      grossIncome: grossIncome,
      standardDeduction: standardDeduction,
      section80C: total80C,
      section80D: total80D,
      hra: hra,
      taxableIncome: taxableIncome,
      taxBeforeRebate: tax,
      rebate: rebate,
      surcharge: surcharge,
      cess: cess,
      totalTax: totalTax,
      takeHome: takeHome,
    );
  }
  
  static TaxCalculation calculateNewRegime({
    required double grossIncome,
  }) {
    // Standard deduction in new regime (₹50,000 from AY 2024-25)
    final standardDeduction = 50000.0;
    
    // Taxable income (no other deductions in new regime)
    final taxableIncome = max(0.0, grossIncome - standardDeduction).toDouble();
    
    // Calculate tax
    double tax = _calculateTaxFromSlabs(taxableIncome, newRegimeSlabs);
    
    // Apply Section 87A rebate (₹25,000 if income ≤ ₹7L in new regime)
    double rebate = 0;
    if (taxableIncome <= 700000) {
      rebate = min(tax, 25000.0).toDouble();
    }
    
    final taxAfterRebate = max(0.0, tax - rebate).toDouble();
    
    // Calculate surcharge
    final surcharge = _calculateSurcharge(taxableIncome, taxAfterRebate);
    
    // Calculate cess (4% on tax + surcharge)
    final cess = (taxAfterRebate + surcharge) * 0.04;
    
    // Total tax
    final totalTax = taxAfterRebate + surcharge + cess;
    
    // Take home
    final takeHome = grossIncome - totalTax;
    
    return TaxCalculation(
      grossIncome: grossIncome,
      standardDeduction: standardDeduction,
      section80C: 0,
      section80D: 0,
      hra: 0,
      taxableIncome: taxableIncome,
      taxBeforeRebate: tax,
      rebate: rebate,
      surcharge: surcharge,
      cess: cess,
      totalTax: totalTax,
      takeHome: takeHome,
    );
  }
  
  static double _calculateTaxFromSlabs(
    double taxableIncome,
    List<Map<String, dynamic>> slabs,
  ) {
    double tax = 0;
    
    for (var slab in slabs) {
      final minValue = (slab['min'] as num).toDouble();
      final maxValue = (slab['max'] as num).toDouble();
      final rate = (slab['rate'] as num).toDouble();
      
      if (taxableIncome > minValue) {
        final taxableInThisSlab = _min(taxableIncome - minValue, maxValue - minValue);
        tax += taxableInThisSlab * rate;
      }
    }
    
    return tax;
  }
  
  static double _calculateSurcharge(double taxableIncome, double tax) {
    // Surcharge rates based on income
    if (taxableIncome > 50000000) {
      // > ₹5 Cr: 37% surcharge
      return tax * 0.37;
    } else if (taxableIncome > 20000000) {
      // ₹2-5 Cr: 25% surcharge
      return tax * 0.25;
    } else if (taxableIncome > 10000000) {
      // ₹1-2 Cr: 15% surcharge
      return tax * 0.15;
    } else if (taxableIncome > 5000000) {
      // ₹50L-1Cr: 10% surcharge
      return tax * 0.10;
    }
    
    return 0;
  }
  
  // Custom min function to avoid conflict
  static double _min(double a, double b) {
    return a < b ? a : b;
  }
  
  // Helper to get effective tax rate
  static double getEffectiveTaxRate(double totalTax, double grossIncome) {
    if (grossIncome == 0) return 0;
    return (totalTax / grossIncome) * 100;
  }
  
  // Helper to get marginal tax rate
  static double getMarginalTaxRate(double taxableIncome, bool isOldRegime) {
    final slabs = isOldRegime ? oldRegimeSlabs : newRegimeSlabs;
    
    for (var slab in slabs) {
      final minValue = (slab['min'] as num).toDouble();
      final maxValue = (slab['max'] as num).toDouble();
      final rate = (slab['rate'] as num).toDouble();
      
      if (taxableIncome >= minValue && taxableIncome < maxValue) {
        return rate * 100;
      }
    }
    
    return 30.0; // Highest slab
  }
}