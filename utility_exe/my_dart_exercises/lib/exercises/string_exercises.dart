// Bài 1
String formatName(String? input) {
  if (input == null || input.trim().isEmpty) return "";

  final parts = input.trim().toLowerCase().split(RegExp(r'\s+'));

  final formatted = parts
      .map((word) {
        return word[0].toUpperCase() + word.substring(1);
      })
      .join(' ');

  return formatted;
}

// Bài 2
bool validatePassword(String? password, {bool verbose = false}) {
  if (password == null) {
    if (verbose) print('Password cannot be null');
    return false;
  }

  List<String> errors = [];

  if (password.length < 8) {
    errors.add('Password must be at least 8 characters');
  }

  if (!password.contains(RegExp(r'[A-Z]'))) {
    errors.add('Password must contain at least 1 uppercase letter');
  }

  if (!password.contains(RegExp(r'[a-z]'))) {
    errors.add('Password must contain at least 1 lowercase letter');
  }

  if (!password.contains(RegExp(r'[0-9]'))) {
    errors.add('Password must contain at least 1 number');
  }

  if (!password.contains(RegExp(r'[@#$%^&*(),.?":{}|<>!]'))) {
    errors.add('Password must contain at least 1 special character');
  }

  if (verbose && errors.isNotEmpty) {
    print('Password validation failed:');
    for (var error in errors) {
      print('  - $error');
    }
  }

  return errors.isEmpty;
}

// Bài 3
bool isAnagram(String? s1, String? s2) {
  if (s1 == null || s2 == null) return false;

  // Loại bỏ khoảng trắng và chuyển về chữ thường
  String cleaned1 = s1.replaceAll(' ', '').toLowerCase();
  String cleaned2 = s2.replaceAll(' ', '').toLowerCase();

  if (cleaned1.length != cleaned2.length) return false;

  // Sắp xếp các ký tự và so sánh
  List<String> chars1 = cleaned1.split('')..sort();
  List<String> chars2 = cleaned2.split('')..sort();

  return chars1.join() == chars2.join();
}
