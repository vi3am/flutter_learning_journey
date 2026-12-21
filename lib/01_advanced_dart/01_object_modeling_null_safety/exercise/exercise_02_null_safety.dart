
// Exercise 2: Null safety.
//
// Your task:
// 1. Declare a nullable String named phoneNumber.
// 2. Print its initial value (it should be null).
// 3. Assign a phone number and print it.
// 4. Create another nullable String for an emergency contact.
// 5. Use ?? to display 'No contact provided' when it is null.

void main() {
  String? phoneNumber;

  print('Initial phone: $phoneNumber');

  phoneNumber = '012345678';
  print('Updated phone: $phoneNumber');

  String? emergencyContact;

  // TODO: Use ?? to create a display value with a fallback message.
  final displayContact = emergencyContact ?? 'No contact provided';

  print('Emergency contact: $displayContact');
}
