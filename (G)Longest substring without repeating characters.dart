int lengthOfLongestSubstring(String s) {
  int maxLength = 0;
  int start = 0;
  Map<String, int> charIndexMap = {};

  for (int end = 0; end < s.length; end++) {
    String currentChar = s[end];

    if (charIndexMap.containsKey(currentChar) && charIndexMap[currentChar]! >= start) {
      start = charIndexMap[currentChar]! + 1;
    }

    charIndexMap[currentChar] = end;

    maxLength = maxLength > (end - start + 1) ? maxLength : (end - start + 1);
  }

  return maxLength;
}

void main() {
  String input = "abcabcbb";
  int result = lengthOfLongestSubstring(input);
  print("Length of the longest substring without repeating characters: $result");
}
