import 'dart:io';

// 1
String checkSquare({int? length, int? breadth}) {
  return length == breadth ? "this is a sqaure" : "this is not a sqaure";
}

// 2
String evaluateMarks({double mark=0}) {
  if (mark < 0 || mark > 100) {
    return "the provided input is invvalid";
  } else if (mark <= 25) {
    return "F";
  } else if (mark <= 45) {
    return "E";
  } else if (mark <= 50) {
    return "D";
  } else if (mark <= 60) {
    return "C";
  } else if (mark <= 80) {
    return "B";
  } else {
    return "A";
  }
}

//3
double attendanceEvaluation({int classHeld=0, int classAttended=0}) {
  if (classAttended > classHeld) {
    print("the class attended should be less than the class heald");
    return 0;
  }
  double attendancePercent = (classAttended / classHeld) * 100;

  return attendancePercent;
}

// 4
int reverseNumber({int number=0}) {
  int num = number;
  int reversed = 0;

  while (num > 0) {
    int digit = num % 10;
    reversed = reversed * 10 + digit;
    num = num ~/ 10;
  }

  return reversed;
}

// 5
double tempConverter({int temp = 0, int option = 0}) {
  if (option == 1) {
    return (temp * (9 / 5)) + 32;
  }

  return (temp - 32) * (5 / 9);
}

// 6
String checkNum({int number=0}) {
  if (number < 0) {
    return "the number is negative";
  } else if (number == 0) {
    return "the number is zero";
  }

  String oddEven = number % 2 == 0 ? "even" : "odd";
  return "the number is positive and is $oddEven";
}

// 7
void fibonacciSeries({int maxValue=0}) {
  int prevNumber = 0;
  int startNumber = 1;
  int next;

  print(prevNumber);
  print(startNumber);
  while (prevNumber + startNumber <= maxValue) {
    next = prevNumber + startNumber;
    print(next);

    prevNumber = startNumber;
    startNumber = next;
  }
}

// 8
String countStrings({String word = ""}) {
  List<String> vowel = ['a', 'e', 'i', 'o', 'u'];
  int vowelCounter = 0;
  int numberCounter = 0;
  int constantCounter = 0;
  int specialCharacterCounter = 0;
  for (int i = 0; i < word.length; i++) {
    String char = word[i].toLowerCase();

    if (vowel.contains(char)) {
      vowelCounter++;
    } else if (RegExp(r'[a-z]').hasMatch(char)) {
      constantCounter++;
    } else if (RegExp(r'[0-9]').hasMatch(char)) {
      numberCounter++;
    } else if (char != ' ') {
      specialCharacterCounter++;
    }
  }

  return '''
    The word has $vowelCounter number of vowels, $constantCounter number of consonants,
    $numberCounter number of integers and $specialCharacterCounter number of special characters.
    ''';
}

//9
bool palindrome({int number=0}) {
  int checkNum = number;
  int reverseNum = 0;
  while (checkNum > 0) {
    reverseNum = reverseNum * 10 + checkNum % 10;
    checkNum = checkNum ~/ 10;
  }

  if (number == reverseNum) {
    return true;
  }

  return false;
}

// 10
int factorial({int number=0}) {
  int newNum = 1;
  for (int i = number; i >= 1; i--) {
    newNum = newNum * i;
  }
  return newNum;
}

int recursionFactorial({int number=0}) {
  if (number - 1 == 0) {
    return number;
  }
  return number * recursionFactorial(number: number - 1);
}

//11
void numberCheck({required List<int> number}) {
  int maxValue = number.reduce(
    (value, element) => value > element ? value : element,
  );
  int minValue = number.reduce(
    (value, element) => value < element ? value : element,
  );

  int total = number.reduce((value, element) => value + element);
  double average = total / number.length;

  print("the max value is $maxValue");
  print("the min value is $minValue");
  print("the average is $average");
}

//12
bool leapYear({int year = 2026}) {
  if (year % 4 == 0) {
    if (year % 100 == 0) {
      if (year % 400 == 0) {
        return true;
      } else {
        return false;
      }
    } else {
      return true;
    }
  }
  return false;
}

//13
void calculator({double num1 =1 , double num2=1, required String operator}) {
  double result = 0;

  switch (operator) {
    case '+':
      result = num1 + num2;
      print(result);
      break;

    case '-':
      result = num1 - num2;
      print(result);
      break;

    case '*':
      result = num1 * num2;
      print(result);
      break;

    case '/':
      if (num2 == 0) {
        print('   Cannot divide $num1 by zero.');
        return;
      }
      result = num1 / num2;

      break;

    case '%':
      if (num2 == 0) {
        print('   Cannot calculate remainder when dividing by zero.');
        return;
      }
      result = num1 % num2;
      break;
  }
}

// 14
void table({int number = 1}) {
  for (int i = 1; i <= 10; i++) {
    print("$number x $i = ${number * i}"); 
  }
}

void main() {
  //1
  // stdout.writeln("enter length");
  // int? length = int.parse(stdin.readLineSync()!);
  // stdout.writeln("enter breadth");
  // int? breadth = int.parse(stdin.readLineSync()!);

  // print(checkSquare(length: length, breadth: breadth));

  //2
  // stdout.writeln("enter marks");
  // double? marks = double.parse(stdin.readLineSync()!); 
  // String evaluation = evaluateMarks(mark: marks);
  // print("the marking of the student is $evaluation");

  // 3
  // stdout.writeln("enter totalClass");
  // int? totalClass = int.parse(stdin.readLineSync()!); 
  // stdout.writeln("enter classAttended");
  // int? classAttended = int.parse(stdin.readLineSync()!); 
  // double percent = attendanceEvaluation(classHeld: totalClass, classAttended: classAttended);
  // percent > 75
  //     ? print(
  //         "the attendace of the student is $percent so he/she can attend the exam ",
  //       )
  //     : print(
  //         "the attendance of the student is $percent so he/she cannot attend the exam",
  //       );

  // 4
  // stdout.writeln("enter a number ");
  // int? number = int.parse(stdin.readLineSync()!);
  // print("number and it's reverse is ${reverseNumber(number: number)}");

  // 5
  // stdout.writeln("Enter the temperature that you want to convert");
  // int? temp = int.parse(stdin.readLineSync()!);
  // stdout.writeln("what do you want to convert ? enter 1 for C->F , 2 for F->C");
  // int? option = int.parse(stdin.readLineSync()!);
  // print(
  //   "the value has been converted to ${tempConverter(temp: temp, option: option)}",
  // );

  // 6
  // stdout.writeln("enter a number");
  // int? number = int.parse(stdin.readLineSync()!);
  // print(checkNum(number: number));

  // 7
  // stdout.writeln("enter the number for fibonacci series");
  // int? number = int.parse(stdin.readLineSync()!);
  // fibonacciSeries(maxValue: number);

  // 8
  // stdout.writeln("enter a word ");
  // String? word = stdin.readLineSync();
  // print(countStrings(word: word ?? ""));

  // 9
  // stdout.writeln("enter a number to check if it is palindrome or not ");
  // int? number = int.parse(stdin.readLineSync()!);
  // palindrome(number: number)? print("the number is palindrome") : print("the number is not palindrome");

  // 10
  // stdout.writeln("Enter a number for factorial");
  // int? number = int.parse(stdin.readLineSync()!);
  // print(factorial(number: number));
  // print(recursionFactorial(number: number));

  //11
  // print('Enter the count of numbers:');
  // int count = int.parse(stdin.readLineSync()!);

  // List<int> numbers = [];

  // print('Enter $count numbers:');
  // for (int i = 0; i < count; i++) {
  //   int number = int.parse(stdin.readLineSync()!);
  //   numbers.add(number);
  // }
  // numberCheck(number: numbers);

  // 12
  // stdout.writeln("enter a year");
  // int? year = int.parse(stdin.readLineSync()!);
  // leapYear(year: year)
  //     ? print("the year is a leap year")
  //     : print("the year is not a leap year");

  // 13
  // stdout.writeln("enter first number");
  // double? num1 = double.parse(stdin.readLineSync()!);
  // stdout.writeln("enter second number");
  // double? num2 = double.parse(stdin.readLineSync()!);
  // stdout.writeln(
  //   "enter the operation that you want to perfome in these two number",
  // );
  // String? operator = stdin.readLineSync();
  // calculator(num1: num1, num2: num2, operator: operator!);

  // 14
  stdout.writeln("enter a number");
  int? number = int.parse(stdin.readLineSync()!);
  table(number: number);
}