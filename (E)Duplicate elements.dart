List<T> removeDuplicates<T>(List<T> inputList) {
  return inputList.toSet().toList();
}

void main() {
  List<int> numbers = [1, 2, 2, 3, 4, 4, 5];
  List<int> uniqueNumbers = removeDuplicates(numbers);

  print("Original List: $numbers");
  print("List after removing duplicates: $uniqueNumbers");
}
