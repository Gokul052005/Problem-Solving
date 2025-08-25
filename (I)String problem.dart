String expandString(String input) {
  StringBuffer result = StringBuffer();
  int i = 0;

  while (i < input.length) {
  
    String char = input[i];
    i++;

    String numStr = '';
    while (i < input.length && isDigit(input[i])) {
      numStr += input[i];
      i++;
    }

    int count = int.parse(numStr);
    result.write(char * count);
  }

  return result.toString();
}

bool isDigit(String ch) {
  return ch.codeUnitAt(0) >= '0'.codeUnitAt(0) && ch.codeUnitAt(0) <='9'.codeUnitAt(0);
}

void main() {
  print(expandString("a1b10"));       
  print(expandString("b3c6d15"));     
}
