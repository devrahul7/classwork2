class ArmstrongScreenModel {
  final int value;
  final int sum; // Keep this as 'sum' since it's an Armstrong number
  final bool isArmstrong;

  // FIX: Change 'this.square' to 'this.sum' to match the variable above
  ArmstrongScreenModel({
    required this.value,
    required this.sum, 
    required this.isArmstrong,
  });

  static ArmstrongScreenModel check(int n) {
    int originalNumber = n;
    int digitCount = n.toString().length;
    int totalSum = 0;
    int temp = n;

    // Logic to calculate the sum of powers
    while (temp > 0) {
      int digit = temp % 10; 
      
      int powerResult = 1;
      for (int i = 0; i < digitCount; i++) {
        powerResult *= digit;
      }
      
      totalSum += powerResult;
      temp ~/= 10; 
    }

    // Return using the correct parameter name 'sum'
    return ArmstrongScreenModel(
      value: originalNumber,
      sum: totalSum, 
      isArmstrong: totalSum == originalNumber,
    );
  }
}