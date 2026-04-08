abstract class ApiClient {
  Future<Map<String, dynamic>> login(String email, String password);
  Future<List<Map<String, dynamic>>> fetchTodos(String token);
  Future<Map<String, dynamic>> addTodo(String token, String title);
}