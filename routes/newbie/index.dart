import 'package:dart_frog/dart_frog.dart';
import 'package:test_dartfrog/request_context_extension.dart';

Future<Response> onRequest(RequestContext context) async {
  final greet = await context.readAsync<String>();

  return Response(body: greet);
}
