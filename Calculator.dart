import 'dart:io';

void main() {
  print('--- Calculator ---');

  int num1, num2;
  print('Enter First Number:');
  num1 = int.parse(stdin.readLineSync()!);
  print('Enter Second Number:');
  num2 = int.parse(stdin.readLineSync()!);
  
  String choice = operandChoice();
  num answer = 0.0; 

  if (choice == '+') {
    answer = num1 + num2;
    print('The sum is = $answer');
  } else if (choice == '-') {
    answer = num1 - num2;
    print('The diff is = $answer');
  } else if (choice == '*') {
    answer = num1 * num2;
    print('The mul is = $answer');
  } else if (choice == '/') {
    if (num2 != 0) {
      answer = num1 / num2;
      print('The div is = $answer');
    } else {
      print('Error: Division by zero is not allowed.');
    }
  } else {
    print('Invalid operator selected.');
  }
}

String operandChoice() {
  print('Choose an operator (+, -, *, /):');
  return stdin.readLineSync()!;
}