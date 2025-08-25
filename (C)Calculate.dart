int sumOfDigits(int num) {
  int sum = 0;

  while (num > 0) {
    sum += num % 10;  
    num ~/= 10;       
  }

  return sum;
}

void main() {
  int num = 641108;
  int result = sumOfDigits(num);
  print("Sum of digits in $num is: $result");
}
