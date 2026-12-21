
// Lesson 1 - Example 2: Null safety.
//
// Run this file with:
// dart run examples/example_02_null_safety.dart

void main() {
  // A non-nullable String must always contain a String.
  String userName = 'Jake';

  // A nullable String can contain a String or null.
  String? phoneNumber;

  print('Name: $userName');
  print('Initial phone: $phoneNumber');

  // A value can be assigned later.
  phoneNumber = '012345678';
  print('Updated phone: $phoneNumber');

  // ?? supplies a fallback value when the left side is null.
  String? emergencyContact;
  final displayContact = emergencyContact ?? 'No contact provided';
  print('Emergency contact: $displayContact');

  // ?. accesses length only when phoneNumber is not null.
  print('Phone number length: ${phoneNumber?.length}');

  // If the nullable value is null, the result of ?. is null.
  String? optionalName;
  print('Optional name length: ${optionalName?.length}');
}
