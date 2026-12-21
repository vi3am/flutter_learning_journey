
import 'dart:async';

// Stream that sends values and then throws an error.
Stream<String> loadUpdates() async* {
  yield 'Connected to SkillBridge';

  yield 'Checking for updates';

  // This error is delivered through the Stream.
  throw Exception('Server is temporarily unavailable');
}

Future<void> main() async {
  try {
    await for (final update in loadUpdates()) {
      print('Update: $update');
    }

    // final sub = loadUpdates().listen((update){
    //   print('Update: $update');
    //
    // });

  } catch (error) {
    print('Something went wrong: $error');
  } finally {
    // finally always executes after try/catch.
    print('Finished checking updates.');
  }
}