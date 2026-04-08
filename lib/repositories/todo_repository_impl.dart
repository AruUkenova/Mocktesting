import '../models/todo_item.dart';
import '../services/api_client.dart';
import '../services/local_db.dart';
import 'todo_repository.dart';

class TodoRepositoryImpl implements TodoRepository {
  final ApiClient apiClient;
  final LocalDb localDb;

  TodoRepositoryImpl({
    required this.apiClient,
    required this.localDb,
  });

  @override
  Future<void> login(String email, String password) async {
    final result = await apiClient.login(email, password);
    await localDb.saveToken(result['token'] as String);
  }

  @override
  Future<List<TodoItem>> loadTodos() async {
    final token = await localDb.getToken();
    if (token == null) {
      throw Exception('No token');
    }

    final list = await apiClient.fetchTodos(token);
    return list.map(TodoItem.fromJson).toList();
  }

  @override
  Future<TodoItem> addTodo(String title) async {
    final token = await localDb.getToken();
    if (token == null) {
      throw Exception('No token');
    }

    final json = await apiClient.addTodo(token, title);
    return TodoItem.fromJson(json);
  }

  @override
  Future<void> logout() async {
    await localDb.clearToken();
  }
}