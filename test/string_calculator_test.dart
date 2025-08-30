import 'package:string_calculator/string_calculator.dart';
import 'package:test/test.dart';

void main() {
  //First Test (Empty String)
  test('returns 0 for an empty string', () {
    final calculator = StringCalculator();
    expect(calculator.add(""), 0);
  });

  //Test: One Number
  test('returns the number itself if only one number is given', () {
    final calculator = StringCalculator();
    expect(calculator.add("1"), 1);
  });

  //Two Numbers (Comma Separated)
  test('returns sum of two numbers separated by comma', () {
    final calculator = StringCalculator();
    expect(calculator.add("1,5"), 6);
  });

  //Multiple Numbers
  test('handles any amount of numbers', () {
    final calculator = StringCalculator();
    expect(calculator.add("1,2,3,4"), 10);
  });

  //Handle Newlines
  test('handles new lines as delimiter', () {
    final calculator = StringCalculator();
    expect(calculator.add("1\n2,3"), 6);
  });

  //Support Custom Delimiters
  test('supports custom delimiter', () {
    final calculator = StringCalculator();
    expect(calculator.add("//;\n1;2"), 3);
  });

  //Negative Numbers
  test('throws exception for negative numbers', () {
    final calculator = StringCalculator();
    expect(
      () => calculator.add("1,-2,3,-5"),
      throwsA(
        predicate(
          (e) =>
              e is Exception &&
              e.toString() == "Exception: negative numbers not allowed -2,-5",
        ),
      ),
    );
  });
}
