// ignore_for_file: avoid_print

import 'package:dart_frog/dart_frog.dart';
// import 'package:test_dartfrog/request_context_extension.dart';

Response onRequest(RequestContext context, String name) {
  // print(context.request.method);
  // print('URI: ${context.request.uri}');
  // print('URL: ${context.request.url}');
  // print('Body: ${await context.request.body()}');

  print('Request is handled.');

  final greeting = context.read<String>();

  return Response(body: '$greeting $name! Ogenki desu ka?');
}
