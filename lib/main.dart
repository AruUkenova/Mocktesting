import 'package:flutter/material.dart';

import 'di/locator.dart';
import 'repositories/todo_repository.dart';
import 'models/todo_item.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await setupProdDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Testing HW',
      home: const LoginPage(),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  bool loading = false;

  @override
  Widget build(BuildContext context) {
    final repo = sl<TodoRepository>();

    return Scaffold(
      appBar: AppBar(title: const Text('Login')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              key: const Key('emailField'),
              controller: emailController,
              decoration: const InputDecoration(labelText: 'Email'),
            ),
            TextField(
              key: const Key('passwordField'),
              controller: passwordController,
              decoration: const InputDecoration(labelText: 'Password'),
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              key: const Key('loginButton'),
              onPressed: loading
                  ? null
                  : () async {
                      setState(() => loading = true);
                      await repo.login(
                        emailController.text,
                        passwordController.text,
                      );
                      if (!mounted) return;
                      Navigator.of(this.context).pushReplacement(
                        MaterialPageRoute(
                          builder: (_) => const TodoListPage(),
                        ),
                      );
                    },
              child: const Text('Login'),
            ),
          ],
        ),
      ),
    );
  }
}

class TodoListPage extends StatefulWidget {
  const TodoListPage({super.key});

  @override
  State<TodoListPage> createState() => _TodoListPageState();
}

class _TodoListPageState extends State<TodoListPage> {
  final addController = TextEditingController();
  List<TodoItem> items = [];
  bool initialized = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (!initialized) {
      initialized = true;
      _load();
    }
  }

  Future<void> _load() async {
    final repo = sl<TodoRepository>();
    final loaded = await repo.loadTodos();
    setState(() {
      items = loaded;
    });
  }

  @override
  Widget build(BuildContext context) {
    final repo = sl<TodoRepository>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Todos'),
        actions: [
          IconButton(
            key: const Key('logoutButton'),
            onPressed: () async {
              await repo.logout();
              if (!mounted) return;
              Navigator.of(this.context).pushReplacement(
                MaterialPageRoute(
                  builder: (_) => const LoginPage(),
                ),
              );
            },
            icon: const Icon(Icons.logout),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              key: const Key('addTodoField'),
              controller: addController,
              decoration: const InputDecoration(labelText: 'New todo'),
            ),
            const SizedBox(height: 8),
            ElevatedButton(
              key: const Key('addTodoButton'),
              onPressed: () async {
                final newItem = await repo.addTodo(addController.text);
                setState(() {
                  items.add(newItem);
                  addController.clear();
                });
              },
              child: const Text('Add'),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: items.length,
                itemBuilder: (_, index) {
                  return ListTile(
                    title: Text(items[index].title),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}