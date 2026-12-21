import 'dart:async';

// Simulate messages arriving from SkillBridge.
Stream<String> messageStream() async* {
  yield 'Hello from SkillBridge!';

  await Future.delayed(const Duration(seconds: 1));

  yield 'Your skill request was received.';

  await Future.delayed(const Duration(seconds: 1));

  yield 'A learner replied to your request.';
}

Future<void> main() async {
  print('Opening message listener...');

  // listen() starts listening to the Stream.
  // It returns a StreamSubscription.
  final subscription = messageStream().listen(
        (message) {
      // This callback runs whenever a new message arrives.
      print('Message: $message');
    },

    onError: (error) {
      // Runs if the Stream sends an error.
      print('Error: $error');
    },

    onDone: () {
      // Runs when the Stream finishes.
      print('Message stream completed.');
    },
  );

  // Wait for the example messages to arrive.
  await Future.delayed(const Duration(seconds: 3));

  // Cancel the subscription when we no longer need it.
  await subscription.cancel();

  print('Listener cancelled.');
}