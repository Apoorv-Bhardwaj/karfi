

// Hello there stranger looking at my code, if you dont understand any part please dont hesitate to contact me 
// at notapoorvbhardwaj@gmail.com

class GSTCalculation {
  final double exPrice;
  final double taxOld;
  final double priceOld;
  final double taxNew;
  final double priceNew;
  final double absoluteChange;
  final double percentChange;
  final double monthlyImpact;
  final String businessMarginNote;
  final double govRevenueChange;
  
  GSTCalculation({
    required this.exPrice,
    required this.taxOld,
    required this.priceOld,
    required this.taxNew,
    required this.priceNew,
    required this.absoluteChange,
    required this.percentChange,
    required this.monthlyImpact,
    required this.businessMarginNote,
    required this.govRevenueChange,
  });
}

class GSTCalculator {
  static const Map<String, double> categoryRates = {
    'essentials': 0.05,
    'electronics': 0.18,
    'mobiles': 0.18,
    'medicines': 0.05,
    'luxury': 0.28,
  };
  
  static GSTCalculation calculate({
    required double inputPrice,
    required bool priceIncludesGST,
    required double oldRate,
    required double newRate,
    required double passThroughFrac,
    required int monthlyUnits,
    required bool isRegistered,
    double estimatedSalesVolume = 1000000, // Default ₹10L
  }) {
    // Step 0: Normalize input
    final exPrice = priceIncludesGST 
        ? inputPrice / (1 + oldRate)
        : inputPrice;
    
    // Step 1: Old tax & old price
    final taxOld = exPrice * oldRate;
    final priceOld = exPrice + taxOld;
    
    // Step 2: New tax & raw delta
    final taxNew = exPrice * newRate;
    final deltaTax = taxNew - taxOld;
    
    // Step 3: Pass-through to consumer
    final priceNew = priceOld + (passThroughFrac * deltaTax);
    
    // Step 4: Monthly household impact
    final monthlyImpact = (priceNew - priceOld) * monthlyUnits;
    
    // Step 5: Business margin note
    String businessMarginNote;
    if (isRegistered) {
      businessMarginNote = 'Registered seller can claim ITC. Consumer-facing impact only.';
    } else {
      businessMarginNote = 'Unregistered seller may absorb ${((1 - passThroughFrac) * 100).toStringAsFixed(0)}% of the tax change.';
    }
    
    // Step 6: Government revenue estimate
    final govRevenueChange = estimatedSalesVolume * (newRate - oldRate);
    
    // Calculate changes
    final absoluteChange = priceNew - priceOld;
    final percentChange = ((absoluteChange / priceOld) * 100);
    
    return GSTCalculation(
      exPrice: exPrice,
      taxOld: taxOld,
      priceOld: priceOld,
      taxNew: taxNew,
      priceNew: priceNew,
      absoluteChange: absoluteChange,
      percentChange: percentChange,
      monthlyImpact: monthlyImpact,
      businessMarginNote: businessMarginNote,
      govRevenueChange: govRevenueChange,
    );
  }
}