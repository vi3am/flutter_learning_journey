
class SkillOffer {
  final String id;
  final String skillName;
  final String userName;

  const SkillOffer({
    required this.id,
    required this.skillName,
    required this.userName,
  });
}

Future<List<SkillOffer>> fetchSkillOffers() async {
  print('Fetching skill offers...');

  await Future.delayed(Duration(seconds: 2));

  return [
    SkillOffer(
      id: '1',
      skillName: 'Flutter Development',
      userName: 'Visal',
    ),
    SkillOffer(
      id: '2',
      skillName: 'UI/UX Design',
      userName: 'Dara',
    ),
  ];
}

Future<void> main() async {
  try {
    final offers = await fetchSkillOffers();

    for (final offer in offers) {
      print('${offer.userName} offers ${offer.skillName}');
    }
  } catch (error) {
    print('Error: $error');
  }
}