import 'package:mocktesting/services/api_client.dart';

class FakeApiClient implements ApiClient {
  bool loginCalled = false;
  bool fetchTodosCalled = false;
  bool addTodoCalled = false;

  final List<Map<String, dynamic>> _todos = [
    {'id': 1, 'title': 'Milk'},
    {'id': 2, 'title': 'Bread'},
  ];

  @override
  Future<Map<String, dynamic>> login(String email, String password) async {
    loginCalled = true;
    return {
      'token': 'test-token',
    };
  }

  @override
  Future<List<Map<String, dynamic>>> fetchTodos(String token) async {
    fetchTodosCalled = true;
    return List<Map<String, dynamic>>.from(_todos);
  }

  @override
  Future<Map<String, dynamic>> addTodo(String token, String title) async {
    addTodoCalled = true;

    final item = {
      'id': _todos.length + 1,
      'title': title,
    };

    _todos.add(item);
    return item;
  }
}