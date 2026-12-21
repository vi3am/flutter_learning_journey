// Lesson 2 - Example 5: Running multiple Futures together.
//
// Run:
// dart run examples/example_05_future_wait.dart
//
// Future.wait lets us wait for multiple independent Futures.
// It completes when all supplied Futures complete successfully.

Future<String> fetchUserProfile() async {
  await Future.delayed(const Duration(seconds: 2));
  return 'User profile loaded';
}

Future<List<String>> fetchUserSkills() async {
  await Future.delayed(const Duration(seconds: 1));
  return ['Flutter', 'Dart', 'Python'];
}

Future<void> main() async {
  print('Loading SkillBridge dashboard...');

  // Start both asynchronous operations.
  // Future.wait waits for both results.
  final results = await Future.wait([
    fetchUserProfile(),
    fetchUserSkills(),
  ]);

  // Results are returned in the same order as the Futures provided.
  final profileMessage = results[0] as String;
  final skills = results[1] as List<String>;

  print(profileMessage);
  print('Skills: ${skills.join(', ')}');
  print('Dashboard ready.');
}
