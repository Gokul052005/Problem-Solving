int findMissingNumber(List<int> nums) {
  int n = nums.length + 1; 
  int expectedSum = n * (n + 1) ~/ 2;
  int actualSum = nums.reduce((a, b) => a + b);
  return expectedSum - actualSum;
}

void main() {
  List<int> input = [1, 2, 4, 5];
  int missing = findMissingNumber(input);
  print("Missing number is: $missing");
}
