import 'api_client.dart';

class RealApiClient implements ApiClient {
  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    throw UnimplementedError('RealApiClient must not be used in tests');
  }

  @override
  Future<List<Map<String, dynamic>>> fetchTodos(String token) async {
    throw UnimplementedError('RealApiClient must not be used in tests');
  }

  @override
  Future<Map<String, dynamic>> addTodo(String token, String title) async {
    throw UnimplementedError('RealApiClient must not be used in tests');
  }
}