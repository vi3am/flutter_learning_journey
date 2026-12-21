// Exercise 3: Handle errors in asynchronous code.
//
// Requirements:
// 1. Create Future<String> checkPassword(String password).
// 2. Simulate a one-second delay.
// 3. If password has fewer than 8 characters, throw an Exception.
// 4. Otherwise return 'Password accepted'.
// 5. In main(), call the function inside try/catch/finally.
// 6. Print the error in catch and a completion message in finally.
//
// Starter code:

Future<String> checkPassword(String password) async {
  // TODO: Simulate a one-second delay.

  // TODO: Throw an Exception if password.length < 8.

  // TODO: Return 'Password accepted' when valid.
  return 'TODO';
}

Future<void> main() async {
  try {
    // TODO: Call checkPassword() using await.
    // Try a short password first, then try a valid one.
  } catch (error) {
    // TODO: Print the error message.
  } finally {
    // TODO: Print 'Password check completed.'
  }
}
