import '../models/todo_item.dart';

abstract class TodoRepository {
  Future<void> login(String email, String password);
  Future<List<TodoItem>> loadTodos();
  Future<TodoItem> addTodo(String title);
  Future<void> logout();
}