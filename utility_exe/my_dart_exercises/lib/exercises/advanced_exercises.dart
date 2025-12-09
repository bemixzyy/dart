// Bài 9
int calculateWorkingDays(DateTime? startDate, DateTime? endDate) {
  if (startDate == null || endDate == null) {
    throw ArgumentError('Dates cannot be null');
  }

  if (endDate.isBefore(startDate)) {
    throw ArgumentError('End date must be after start date');
  }

  int workingDays = 0;
  DateTime current = startDate;

  while (current.isBefore(endDate) || current.isAtSameMomentAs(endDate)) {
    if (current.weekday != DateTime.saturday &&
        current.weekday != DateTime.sunday) {
      workingDays++;
    }
    current = current.add(Duration(days: 1));
  }

  return workingDays;
}

// Bài 10
String numberToVietnameseWords(int? number) {
  if (number == null) return '';
  if (number == 0) return 'Không đồng';
  if (number < 0 || number >= 1000000000) {
    throw ArgumentError('Number must be between 0 and 999,999,999');
  }

  final units = [
    '',
    'một',
    'hai',
    'ba',
    'bốn',
    'năm',
    'sáu',
    'bảy',
    'tám',
    'chín',
  ];

  String readThreeDigits(int num) {
    if (num == 0) return '';

    int hundreds = num ~/ 100;
    int tens = (num % 100) ~/ 10;
    int ones = num % 10;

    String result = '';

    if (hundreds > 0) {
      result += '${units[hundreds]} trăm';
    }

    if (tens > 1) {
      result += ' ${units[tens]} mươi';
      if (ones == 1) {
        result += ' mốt';
      } else if (ones == 5 && tens > 0) {
        result += ' lăm';
      } else if (ones > 0) {
        result += ' ${units[ones]}';
      }
    } else if (tens == 1) {
      result += ' mười';
      if (ones > 0) {
        result += ' ${units[ones]}';
      }
    } else if (tens == 0 && ones > 0) {
      if (hundreds > 0) {
        result += ' lẻ';
      }
      result += ' ${units[ones]}';
    }

    return result.trim();
  }

  int millions = number ~/ 1000000;
  int thousands = (number % 1000000) ~/ 1000;
  int remainder = number % 1000;

  String result = '';

  if (millions > 0) {
    result += readThreeDigits(millions) + ' triệu';
  }

  if (thousands > 0) {
    result += ' ' + readThreeDigits(thousands) + ' nghìn';
  }

  if (remainder > 0) {
    result += ' ' + readThreeDigits(remainder);
  }

  result = result.trim();
  return result[0].toUpperCase() + result.substring(1) + ' đồng';
}
