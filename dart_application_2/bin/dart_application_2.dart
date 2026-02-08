import 'dart:io';

void main() {
  while (true) {
    print('Введите первое число:');
    double num1 = double.parse(stdin.readLineSync()!);
    print('Введите второе число:');
    double num2 = double.parse(stdin.readLineSync()!);
    
    print('\nВыберите операцию:');
    print('1. сложение');
    print('2. вычитание');
    print('3. умножение');
    print('4. деление');
    print('5. целочисленное деление');
    print('6. остаток от деления');
    
    String choice = stdin.readLineSync()!;
  
    double result = 0;
    bool error = false;
    
    if (choice == '1') {
      result = num1 + num2;
      print('Результат: $num1 + $num2 = $result');
    } 
    else if (choice == '2') {
      result = num1 - num2;
      print('Результат: $num1 - $num2 = $result');
    } 
    else if (choice == '3') {
      result = num1 * num2;
      print('Результат: $num1 * $num2 = $result');
    } 
    else if (choice == '4') {
      if (num2 != 0) {
        result = num1 / num2;
        print('Результат: $num1 / $num2 = $result');
      } else {
        error = true;
        print('нельзя делить на ноль');
      }
    } 
    else if (choice == '5') {
      if (num2 != 0) {
        int intResult = num1 ~/ num2;
        print('Результат: $num1 ~/ $num2 = $intResult');
      } else {
        error = true;
        print('нельзя делить на ноль');
      }
    } 
    else if (choice == '6') {
      if (num2 != 0) {
        result = num1 % num2;
        print('Результат: $num1 % $num2 = $result');
      } else {
        error = true;
        print('нельзя делить на ноль');
      }
    } 
    else {
      error = true;
      print('неверный выбор операции');
    }
    
    if (!error) {
      print('\nСравнение чисел');
      print('$num1 == $num2: ${num1 == num2}');
      print('$num1 != $num2: ${num1 != num2}');
      print('$num1 > $num2: ${num1 > num2}');
      print('$num1 < $num2: ${num1 < num2}');
      print('$num1 >= $num2: ${num1 >= num2}');
      print('$num1 <= $num2: ${num1 <= num2}');
    }
    
    print('\nЛогические операции');
    bool a = num1 > 0;
    bool b = num2 > 0;
    
    print('a && b: ${a && b}');
    print('a || b: ${a || b}');
    print('!a: ${!a}');
    
    print('\nХотите продолжить? (y/n)');
    String answer = stdin.readLineSync()!.toLowerCase();
    
    if (answer == 'n') {
      break;
    }
  }
}