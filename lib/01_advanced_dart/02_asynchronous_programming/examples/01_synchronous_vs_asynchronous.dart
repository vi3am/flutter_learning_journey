// Lesson 2 - Example 1: Synchronous vs asynchronous code.
//
// Run:
// dart run examples/01_synchronous_vs_asynchronous.dart
//
// Synchronous code runs one statement at a time.
// Asynchronous work can take time without blocking the whole program.

import 'dart:async';

void main() {
  print('1. Program started');

  // This function schedules work to finish after two seconds.
  // It returns immediately, so the next print can run now.
  Future.delayed(const Duration(seconds: 2), () {
    print('3. Delayed task finished');
  });

  // This line runs before the delayed callback.
  print('2. Program continues while waiting');
}
