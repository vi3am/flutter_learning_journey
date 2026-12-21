// Lesson 2 - Example 2: Future<T>.
//
// Run:
// dart run examples/02_future.dart
//
// A Future represents one result that will become available later.
// Future<String> means the future result will be a String.

Future<String> fetchUserName() {
  // Simulate waiting for a server response.
  return Future.delayed(
    const Duration(seconds: 2),
        () => 'Visal',
  );
}

Future<void> main() async {
  print('Loading user...');

  // await waits for the Future to complete and gives us its result.
  final userName = await fetchUserName();

  print('User name: $userName');
  print('Finished loading.');
}
