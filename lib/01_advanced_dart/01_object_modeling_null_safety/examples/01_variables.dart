
// Lesson 1 - Example 1: Variables and data types.
//
// Run this file with:
// dart run examples/example_01_variables.dart

void main() {
  // String stores text.
  String userName = 'Jake';

  // int stores whole numbers.
  int userAge = 22;

  // double stores decimal numbers.
  double gpa = 3.75;

  // bool stores true or false.
  bool isStudent = true;

  // var lets Dart infer the type from the assigned value.
  var country = 'Cambodia';

  // final can be assigned only once.
  final currentCourse = 'Flutter Development';

  // const is a compile-time constant.
  const appName = 'SkillBridge';

  print('--- STUDENT INFORMATION ---');
  print('Name: $userName');
  print('Age: $userAge');
  print('GPA: $gpa');
  print('Student: $isStudent');
  print('Country: $country');
  print('Course: $currentCourse');
  print('App: $appName');
}
