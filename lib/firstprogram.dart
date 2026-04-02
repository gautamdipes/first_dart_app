
// Naming convetions 
// snake_case : file 
// PascalCase : Classes 
// camelCase: variable and functions 


// int first ; 
// int second; 
// int third; 


// String interpolation 
// print("the sum of $first and $second : $third ")

void main() {
  print(add(2, 3, 3));
  print(add(2, 3));
  print(add(2, 3, 4, 5)); 
}


// Method overloading: same name different signature 
// optional parameter : [] 
int add(int first, int second, [int third = 0, int fourth = 0]) {
  return first + second + third + fourth;
}

double principal = 45000;
double time = 3;
double rate = 10;
String name = "eye";

void main() {
  print(simpleInterest(principal, rate, time));
  print(areaCircle(10, 4));
  print(areaCircle(10));
  print(calculateArea(radius: 4));
  print(calculateArea(radius: 4, pi: 4));
  print(calculateArea(pi: 5, radius: 4));
  print(palindrome("eye"));
}

// optional parameter : []
// named parameter : {} -> sabai optional hunxa

double simpleInterest(double principal, double rate, double time) {
  return (principal * rate * time) / 100;
}

double calculateArea({required double radius, double pi = 3.14}) {
  return pi * radius * radius;
}

double areaCircle(double radius, [double pie = 3.14]) {
  return pie * (radius * radius);
}

String armStrong(int number) {
  String value = number.toString();
  int newNumber = 0;

  for (int i = 0; i < value.length; i++) {
    newNumber = int.parse(value[i]) * int.parse(value[i]);
  }

  if (newNumber == number) {
    return "the number $number is armstrong";
  }
  return "the number $number is not armstrong";
}

String palindrome(String value) {
  String newWord = "";
  for (int i = 0; i < value.length; i++) {
    newWord += value[i];
  }
  if (newWord.toString() == value) {
    return "$value is palindrome";
  }

  return "$value is not palindrome";
}
