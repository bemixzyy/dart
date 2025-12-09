import 'package:my_dart_exercises/exercises/string_exercises.dart';
import 'package:my_dart_exercises/exercises/map_exercises.dart';
import 'package:my_dart_exercises/exercises/list_exercises.dart';
import 'package:my_dart_exercises/exercises/advanced_exercises.dart';

void main() {
  print('\nBÀI 1: ');
  print(formatName("  nguYễn   vĂn   A  "));

  print('\nBÀI 2: ');
  print(validatePassword('Abc@1234', verbose: true)); // true
  print(validatePassword('weak', verbose: true));

  print('\nBÀI 3: ');
  print(isAnagram('listen', 'silent')); // true
  print(isAnagram('hello', 'world')); // false

  print('\nBÀI 4: ');
  print(findSecondLargest([10, 5, 20, 20, 4, 8])); // 10

  print('\nBÀI 5: ');
  print(moveZerosToEnd([0, 1, 0, 3, 12])); // [1, 3, 12, 0, 0]

  print('\nBÀI 6: ');
  print(findMissingNumber([1, 2, 4, 6, 3, 7, 8])); // 5

  print('\nBÀI 7: ');
  var products = [
    Product('Laptop', 'Electronic'),
    Product('Áo thun', 'Fashion'),
    Product('Điện thoại', 'Electronic'),
    Product('Giày', 'Fashion'),
  ];
  var grouped = groupProductsByCategory(products);
  grouped.forEach((category, items) {
    print('$category: ${items.map((p) => p.name).toList()}');
  });

  print('\nBÀI 8: ');
  print(findIntersection([1, 2, 2, 1], [2, 2])); // [2]

  print('\nBÀI 9: ');
  var start = DateTime(2024, 1, 5); // Friday
  var end = DateTime(2024, 1, 8); // Monday
  print(calculateWorkingDays(start, end)); // 2 (Fri, Mon)

  print('\nBÀI 10: ');
  print(
    numberToVietnameseWords(1250000),
  ); // Một triệu hai trăm năm mươi nghìn đồng
  print(numberToVietnameseWords(105000));
}
