import 'dart:io';

import 'package:dart_frog/dart_frog.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

import '../../routes/newbie/[name].dart' as route;

class _MockRequestContext extends Mock implements RequestContext {}

void main() {
  test('Test untuk /newbie/[name]', () {
    final context = _MockRequestContext();

    when(() => context.read<String>()).thenAnswer((_) => 'Hello');

    final response = route.onRequest(context, 'Kaibutsu');

    expect(response.statusCode, equals(HttpStatus.ok));
    expect(
      response.body(),
      completion(equals('Hello Kaibutsu! Ogenki desu ka?')),
    );
  });
}

// void main() {
//   group('GET /', () {
//     test('responds with a 200 and "Welcome to Dart Frog!".', () {
//       final context = _MockRequestContext();
//       final response = route.onRequest(context);
//       expect(response.statusCode, equals(HttpStatus.ok));
//       expect(
//         response.body(),
//         completion(equals('Welcome to Dart Frog!')),
//       );
//     });
//   });
// }
