import 'dart:io';

void main() {
  print("Enter first number:");
  double? num1 = double.tryParse(stdin.readLineSync()!);

  print("Enter second number:");
  double? num2 = double.tryParse(stdin.readLineSync()!);

  print("Choose operation: (+, -, *, /)");
  String? operator = stdin.readLineSync();

  double result;

  if (num1 == null || num2 == null || operator == null) {
    print("Invalid input.");
    return;
  }

  switch (operator) {
    case '+':
      result = num1 + num2;
      print("Result: $result");
      break;
    case '-':
      result = num1 - num2;
      print("Result: $result");
      break;
    case '*':
      result = num1 * num2;
      print("Result: $result");
      break;
    case '/':
      if (num2 != 0) {
        result = num1 / num2;
        print("Result: $result");
      } else {
        print("Error: Division by zero");
      }
      break;
    default:
      print("Invalid operator.");
  }
}
