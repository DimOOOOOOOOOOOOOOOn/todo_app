import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../models/user.dart';
import '../services/api_service.dart';
import '../widgets/error_display_widget.dart';

class UserTodosScreen extends StatefulWidget {
  const UserTodosScreen({super.key});

  @override
  State<UserTodosScreen> createState() => _UserTodosScreenState();
}

class _UserTodosScreenState extends State<UserTodosScreen> {
  final ApiService _api = ApiService();
  List<User> _users = [];
  User? _selectedUser;
  List<Todo> _todos = [];
  bool _loadingUsers = true;
  bool _loadingTodos = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _loadUsers();
  }

  Future<void> _loadUsers() async {
    setState(() {
      _loadingUsers = true;
      _error = null;
    });
    try {
      final users = await _api.getUsers();
      setState(() {
        _users = users;
        _loadingUsers = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loadingUsers = false;
      });
    }
  }

  Future<void> _loadTodos(int userId) async {
    setState(() {
      _loadingTodos = true;
      _error = null;
    });
    try {
      final todos = await _api.getTodosByUser(userId);
      setState(() {
        _todos = todos;
        _loadingTodos = false;
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
        _loadingTodos = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_loadingUsers) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_error != null && _users.isEmpty) {
      return Scaffold(
        body: ErrorDisplayWidget(message: _error!, onRetry: _loadUsers),
      );
    }

    final completed = _todos.where((t) => t.completed).length;
    final pending = _todos.length - completed;

    return Scaffold(
      appBar: AppBar(title: const Text('Задачі по користувачу')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: DropdownButtonFormField<User>(
              decoration: const InputDecoration(
                labelText: 'Оберіть користувача',
                border: OutlineInputBorder(),
              ),
              value: _selectedUser,
              items: _users
                  .map(
                    (u) =>
                        DropdownMenuItem<User>(value: u, child: Text(u.name)),
                  )
                  .toList(),
              onChanged: (u) {
                setState(() => _selectedUser = u);
                if (u != null) _loadTodos(u.id);
              },
            ),
          ),
          if (_selectedUser != null && _todos.isNotEmpty) ...[
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _statChip('Всього', _todos.length, Colors.blue),
                  _statChip('Виконано', completed, Colors.green),
                  _statChip('Очікує', pending, Colors.orange),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Виконано: ${(completed / _todos.length * 100).toStringAsFixed(0)}%',
                    style: const TextStyle(fontSize: 13, color: Colors.grey),
                  ),
                  const SizedBox(height: 4),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: completed / _todos.length,
                      backgroundColor: Colors.grey[200],
                      color: Colors.green,
                      minHeight: 8,
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 8),
          if (_loadingTodos)
            const Expanded(child: Center(child: CircularProgressIndicator()))
          else
            Expanded(
              child: _todos.isEmpty && _selectedUser != null
                  ? const Center(child: Text('Немає задач'))
                  : ListView.builder(
                      itemCount: _todos.length,
                      itemBuilder: (context, i) {
                        final todo = _todos[i];
                        return ListTile(
                          leading: Icon(
                            todo.completed
                                ? Icons.check_circle
                                : Icons.radio_button_unchecked,
                            color: todo.completed ? Colors.green : Colors.grey,
                          ),
                          title: Text(
                            todo.title,
                            style: TextStyle(
                              decoration: todo.completed
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                        );
                      },
                    ),
            ),
        ],
      ),
    );
  }

  Widget _statChip(String label, int count, Color color) {
    return Chip(
      label: Text(
        '$label: $count',
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: color,
    );
  }
}
