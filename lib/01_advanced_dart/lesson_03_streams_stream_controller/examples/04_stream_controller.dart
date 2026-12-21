import 'dart:async';

Future<void> main() async {

  // Create a StreamController that sends String events.
  final controller = StreamController<String>();

  // Listen to the Stream.
  controller.stream.listen((message) {
    print('New message: $message');
  });

  // Manually send events into the Stream.
  controller.add('Hello!');

  controller.add('Welcome to SkillBridge!');

  controller.add('Your skill request has been accepted.');

  // Close the Stream after sending all events.
  await controller.close();

  print('Stream closed.');
}
