// Lesson 2 - Example 3: async and await with SkillBridge.
//
// Run:
// dart run examples/03_async_await.dart
//
// async marks a function as asynchronous.
// await waits for a Future result inside an async function.

class SkillOffer {
  final String id;
  final String skillName;
  final String userName;

  // Create one immutable SkillOffer.
  const SkillOffer({
    required this.id,
    required this.skillName,
    required this.userName,
  });
}

// This function simulates getting skill offers from an API.
Future<List<SkillOffer>> fetchSkillOffers() async {
  print('Requesting skill offers...');

  // Simulate network delay.
  await Future.delayed(const Duration(seconds: 2));

  // Return sample data after the delay.
  return [
    const SkillOffer(
      id: 'offer_001',
      skillName: 'Flutter Development',
      userName: 'Visal',
    ),
    const SkillOffer(
      id: 'offer_002',
      skillName: 'Python Programming',
      userName: 'Dara',
    ),
  ];
}

Future<void> main() async {
  print('SkillBridge started.');

  // Wait for the list of offers to arrive.
  final offers = await fetchSkillOffers();

  print('\n--- AVAILABLE SKILL OFFERS ---');

  // Loop through the List after the Future has completed.
  for (final offer in offers) {
    print(
      '${offer.userName} offers ${offer.skillName} '
          '(ID: ${offer.id})',
    );
  }

  print('\nFinished loading offers.');
}
