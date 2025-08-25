List<List<int>> permuteUnique(List<int> nums) {
  List<List<int>> result = [];
  nums.sort(); // Sort to handle duplicates
  List<bool> used = List.filled(nums.length, false);

  void backtrack(List<int> current) {
    if (current.length == nums.length) {
      result.add(List.from(current)); 
      return;
    }

    for (int i = 0; i < nums.length; i++) {
      if (used[i]) continue;

      if (i > 0 && nums[i] == nums[i - 1] && !used[i - 1]) continue;

      used[i] = true;
      current.add(nums[i]);

      backtrack(current);

      // Backtrack
      used[i] = false;
      current.removeLast();
    }
  }

  backtrack([]);
  return result;
}

void main() {
  List<int> input1 = [1, 1, 2];
  List<int> input2 = [1, 2, 3];

  print("Input: $input1\nOutput: ${permuteUnique(input1)}\n");
  print("Input: $input2\nOutput: ${permuteUnique(input2)}");
}
