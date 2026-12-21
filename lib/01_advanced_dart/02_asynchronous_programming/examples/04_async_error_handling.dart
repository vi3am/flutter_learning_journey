// Lesson 2 - Example 4: Handling errors from a Future.
//
// Run:
// dart run examples/04_async_error_handling.dart
//
// try contains code that may fail.
// catch handles an error if one occurs.
// finally runs whether the operation succeeds or fails.

Future<String> loginUser(String email, String password) async {
  // Simulate checking credentials with a server.
  await Future.delayed(const Duration(seconds: 1));

  if (password.length < 8) {
    // Throw an exception when the password is too short.
    throw Exception('Password must contain at least 8 characters.');
  }

  return 'Login successful for $email';
}

Future<void> main() async {
  print('Starting login...');

  try {
    // This call will throw an error because the password is too short.
    final result = await loginUser(
      'visal@example.com',
      '12345',
    );

    print(result);
  } catch (error) {
    // This runs when loginUser throws an error.
    print('Login failed: $error');
  } finally {
    // This runs after try/catch in either case.
    print('Login process finished.');
  }
}
