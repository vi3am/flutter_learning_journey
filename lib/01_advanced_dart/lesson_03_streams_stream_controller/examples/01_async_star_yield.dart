import 'dart:async';

// async* means this function produces a Stream<int>.
// The stream will send multiple integer values over time.
Stream<int> countNumbers() async* {
  for (int number = 1; number <= 3; number++) {

    // Wait for one second before sending the next value.
    await Future.delayed(const Duration(seconds: 1));

    // yield sends one value into the Stream.
    yield number;
  }
}

Future<void> main() async {
  print('Starting...');

  // await for waits for each event from the Stream.
  await for (final number in countNumbers()) {
    print('Received: $number');
  }

  // This runs after the Stream finishes.
  print('Finished receiving values.');
}