// ignore_for_file: public_member_api_docs, avoid_print

import 'package:dart_frog/dart_frog.dart';

Middleware greetingProvider() {
  // A lot of codes

  return provider((context) => 'How are you?');
}

Middleware asyncGreetingProvider() {
  return provider<Future<String>>((context) async {
    print('Async Greeting Provider');
    // doing async process
    return 'Hello';
  });
}
