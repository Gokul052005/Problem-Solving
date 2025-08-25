int sumOfTwoLargestUnique(List<int> nums) {
  
  List<int> uniqueNums = nums.toSet().toList();

  if (uniqueNums.length < 2) {
    throw Exception("Not enough unique numbers to find second largest.");
  }

  // Sort in descending order
  uniqueNums.sort((a, b) => b.compareTo(a));

  int largest = uniqueNums[0];
  int secondLargest = uniqueNums[1];

  return largest + secondLargest;
}

void main() {
  List<int> input = [10, 9, 3, 4, 5, 6, 7, 13];
  int result = sumOfTwoLargestUnique(input);
  print("Sum of the largest and second largest unique numbers: $result");
}
