bool isSubsetSum(List<int> arr, int sum) {
  int n = arr.length;
  
  List<List<bool>> dp = List.generate(n + 1, (_) => List.filled(sum + 1, false));

  for (int i = 0; i <= n; i++) {
    dp[i][0] = true;
  }

  
  for (int j = 1; j <= sum; j++) {
    dp[0][j] = false;
  }

  
  for (int i = 1; i <= n; i++) {
    for (int j = 1; j <= sum; j++) {
      if (arr[i - 1] > j) {
        dp[i][j] = dp[i - 1][j];
      } else {
        dp[i][j] = dp[i - 1][j] || dp[i - 1][j - arr[i - 1]];
      }
    }
  }

  return dp[n][sum];
}

void main() {
  List<int> arr1 = [3, 34, 4, 12, 5, 2];
  int sum1 = 9;
  print("Input: $arr1, sum = $sum1 → Output: ${isSubsetSum(arr1, sum1)}");

  List<int> arr2 = [3, 34, 4, 12, 5, 2];
  int sum2 = 30;
  print("Input: $arr2, sum = $sum2 → Output: ${isSubsetSum(arr2, sum2)}");
}
