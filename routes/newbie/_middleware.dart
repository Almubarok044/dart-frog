// ignore_for_file: avoid_print

import 'package:dart_frog/dart_frog.dart';
// import 'package:test_dartfrog/cache_async_greeting_provider.dart';

Handler middleware(Handler handler) {
  return handler.use(
    provider<String>(
      (context) => 'Hello',
    ),
  );
}

// Handler middleware(Handler handler) {
//   return handler.use(
//     cacheAsyncGreetingProvider(),
//   );
// }

// Handler middleware(Handler handler) {
//   return (context) async {
//     // Execute code before request is handled.

//     print('Saving name (${context.request.url}) to database.');
//     // Forward the request to the respective handler.
//     final response = await handler(context);

//     print('Making new response');
//     final newResponse =
//         response.copyWith(body: '${await response.body()}  How are you?');

//     // Execute code after request is handled.
//     // Return a response.
//     return newResponse;
//   };
// }
