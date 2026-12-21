// Lesson 1 - Example 5: Immutable model classes.
//
// 'final' properties cannot be reassigned after construction.
// A 'const' constructor allows constant objects when all values are
// compile-time constants.
// Run this file with:
// dart run examples/example_05_immutable_models.dart

class User {
  final String id;
  final String name;
  final String email;
  final String? phoneNumber; // Optional: may be null.

  const User({
    required this.id,
    required this.name,
    required this.email,
    this.phoneNumber,
  });
}

void main() {
  const user = User(
    id: 'user_001',
    name: 'Visal',
    email: 'visal@example.com',
    phoneNumber: '012345678',
  );

  print('ID: ${user.id}');
  print('Name: ${user.name}');
  print('Email: ${user.email}');
  print('Phone: ${user.phoneNumber}');

  // This would cause a compile-time error because name is final:
  // user.name = 'John';
}
