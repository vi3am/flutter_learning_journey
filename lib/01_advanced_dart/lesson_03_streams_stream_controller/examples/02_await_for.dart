import 'dart:async';

// Create a Stream of skill names.
Stream<String> skillOffers() async* {
  final skills = ['Flutter', 'Python', 'UI Design'];

  for (final skill in skills) {
    await Future.delayed(const Duration(seconds: 1));

    // Send each skill as a Stream event.
    yield skill;
  }
}

Future<void> main() async {
  print('Waiting for skill offers...');

  // Wait for each skill to arrive.
  await for (final skill in skillOffers()) {
    print('New skill offer: $skill');
  }

  print('All skill offers received.');
}