// Bài 4
int? findSecondLargest(List<int>? numbers) {
  if (numbers == null || numbers.length < 2) {
    throw ArgumentError('List must contain at least 2 elements');
  }

  int largest = numbers[0];
  int? secondLargest;

  for (int num in numbers) {
    if (num > largest) {
      secondLargest = largest;
      largest = num;
    } else if (num < largest &&
        (secondLargest == null || num > secondLargest)) {
      secondLargest = num;
    }
  }

  return secondLargest;
}

// Bài 5
List<int> moveZerosToEnd(List<int>? numbers) {
  if (numbers == null || numbers.isEmpty) return [];

  List<int> result = List.from(numbers);
  int writeIndex = 0;

  for (int i = 0; i < result.length; i++) {
    if (result[i] != 0) {
      result[writeIndex] = result[i];
      writeIndex++;
    }
  }

  for (int i = writeIndex; i < result.length; i++) {
    result[i] = 0;
  }

  return result;
}

// Bài 6
int findMissingNumber(List<int>? numbers) {
  if (numbers == null || numbers.isEmpty) {
    throw ArgumentError('List cannot be null or empty');
  }

  int n = numbers.length + 1; // Vì thiếu 1 số
  int expectedSum = n * (n + 1) ~/ 2; // Công thức: n(n+1)/2
  int actualSum = numbers.reduce((a, b) => a + b);

  return expectedSum - actualSum;
}
