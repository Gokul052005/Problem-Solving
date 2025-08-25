int countNegativeElements(List<int> arr) {
  int count = 0;

  for (int num in arr) {
    if (num < 0) {
      count++;
    }
  }

  return count;
}

void main() {
  List<int> arr = [7, 18, 45, -6, 19, -1, 0];
  int result = countNegativeElements(arr);
  print("Total number of negative elements: $result");
}
