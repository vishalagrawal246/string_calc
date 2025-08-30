//First Test (Empty String)

// class StringCalculator {
//   int add(String numbers) {
//     if (numbers.isEmpty) return 0;
//     return int.parse(numbers);
//   }
// }

//Next Test: One Number

// class StringCalculator {
//   int add(String numbers) {
//     if (numbers.isEmpty) return 0;
//     return int.parse(numbers);
//   }
// }

//Two Numbers (Comma Separated)

// class StringCalculator {
//   int add(String numbers) {
//     if (numbers.isEmpty) return 0;

//     final parts = numbers.split(',');
//     return parts.map(int.parse).reduce((a, b) => a + b);
//   }
// }

//Multiple Numbers

// class StringCalculator {
//   int add(String numbers) {
//     if (numbers.isEmpty) return 0;

//     final parts = numbers.split(',');
//     return parts.map(int.parse).reduce((a, b) => a + b);
//   }
// }

//Handle Newlines

// class StringCalculator {
//   int add(String numbers) {
//     if (numbers.isEmpty) return 0;

//     final parts = numbers.split(RegExp(r'[,|\n]'));
//     return parts.map(int.parse).reduce((a, b) => a + b);
//   }
// }

//Support Custom Delimiters

// class StringCalculator {
//   int add(String numbers) {
//     if (numbers.isEmpty) return 0;

//     String delimiterPattern = r'[,|\n]';
//     String input = numbers;

//     if (numbers.startsWith("//")) {
//       final delimiter = numbers[2];
//       delimiterPattern = RegExp.escape(delimiter);
//       input = numbers.split('\n').last;
//     }

//     final parts = input.split(RegExp(delimiterPattern));
//     return parts.map(int.parse).reduce((a, b) => a + b);
//   }
// }

//Negative Numbers
class StringCalculator {
  int add(String numbers) {
    if (numbers.isEmpty) return 0;

    String delimiterPattern = r'[,|\n]';
    String input = numbers;

    if (numbers.startsWith("//")) {
      final delimiter = numbers[2];
      delimiterPattern = RegExp.escape(delimiter);
      input = numbers.split('\n').last;
    }

    final parts = input.split(RegExp(delimiterPattern)).map(int.parse).toList();
    final negatives = parts.where((n) => n < 0).toList();

    if (negatives.isNotEmpty) {
      throw Exception("negative numbers not allowed ${negatives.join(',')}");
    }

    return parts.fold(0, (a, b) => a + b);
  }
}
