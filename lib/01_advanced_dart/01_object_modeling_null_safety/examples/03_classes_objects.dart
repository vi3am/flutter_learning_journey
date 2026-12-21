
// Lesson 1 - Example 3: Classes and objects.
//
// A class is a blueprint. An object is an instance created from that blueprint.
// Run this file with:
// dart run examples/example_03_classes_objects.dart

class User {
  // These are properties: information stored in each User object.
  String name = '';
  String email = '';
  int age = 0;

  // This is a method: an action a User object can perform.
  void introduce() {
    print('Hello, my name is $name.');
    print('My email is $email.');
    print('I am $age years old.');
  }
}

void main() {
  // Create an object from the User class.
  final user = User();

  // Set the object's properties using the dot operator.
  user.name = 'Jake';
  user.email = 'jake@example.com';
  user.age = 22;

  // Call the object's method.
  user.introduce();
}
