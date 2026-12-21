// Lesson 1 - Example 4: Constructors and named parameters.
//
// A constructor initializes an object when it is created.
// Run this file with:
// dart run examples/example_04_constructors.dart

class User {
  final String name;
  final String email;
  final int age;

  // This is a named-parameter constructor.
  // 'required' means the caller must provide each value.
  // 'this.name' assigns the parameter directly to the property.
  User({
    required this.name,
    required this.email,
    required this.age,
  });

  void printProfile() {
    print('Name: $name');
    print('Email: $email');
    print('Age: $age');
  }
}

void main() {
  // Values are passed using parameter names, making the call readable.
  final user = User(
    name: 'Visal',
    email: 'visal@example.com',
    age: 22,
  );

  user.printProfile();
}
