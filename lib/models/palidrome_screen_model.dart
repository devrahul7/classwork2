class PalidromeScreenModel {
  final int value;
  final int reversedValue;
  final bool isPalindrome;

  PalidromeScreenModel({
    required this.value,
    required this.reversedValue,
    required this.isPalindrome,
  });

  static PalidromeScreenModel check(int n) {
    int original = n;
    int reversed = 0;
    int temp = n;

    // Logic: Reverse the number
    // Example: 121 -> 1, then 12, then 121
    while (temp > 0) {
      int remainder = temp % 10;
      reversed = (reversed * 10) + remainder;
      temp ~/= 10;
    }

    return PalidromeScreenModel(
      value: original,
      reversedValue: reversed,
      isPalindrome: original == reversed,
    );
  }
}