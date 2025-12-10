// ignore_for_file: public_member_api_docs, avoid_print

import 'package:dart_frog/dart_frog.dart';

String? result;

Middleware cacheAsyncGreetingProvider() {
  return provider<Future<String>>((context) async {
    if (result == null) {
      print('Cache Async Greeting Provider');
      // doing async process
      result = 'Hello';
    }
    return result!;
  });
}
