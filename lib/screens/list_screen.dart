import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/api_service.dart';
import '../widgets/error_display_widget.dart';
import 'create_edit_screen.dart';

class ListScreen extends StatefulWidget {
  const ListScreen({super.key});

  @override
  State<ListScreen> createState() => _ListScreenState();
}

class _ListScreenState extends State<ListScreen> {
  final ApiService _api = ApiService();
  late Future<List<Todo>> _future;
  String _filter = 'Всі';
  String _search = '';
  List<Todo> _todos = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  void _load() {
    _future = _api.getTodos().then((list) {
      _todos = list;
      return list;
    });
  }

  void _refresh() {
    setState(() => _load());
  }

  List<Todo> _filtered() {
    var list = _todos;
    if (_filter == 'Виконані') list = list.where((t) => t.completed).toList();
    if (_filter == 'Активні') list = list.where((t) => !t.completed).toList();
    if (_search.isNotEmpty) {
      list = list
          .where((t) => t.title.toLowerCase().contains(_search.toLowerCase()))
          .toList();
    }
    return list;
  }

  Future<void> _toggleCompleted(Todo todo) async {
    await _api.toggleCompleted(todo.id, !todo.completed);
    setState(() {
      final i = _todos.indexWhere((t) => t.id == todo.id);
      if (i != -1) {
        _todos[i] = Todo(
          id: todo.id,
          userId: todo.userId,
          title: todo.title,
          completed: !todo.completed,
        );
      }
    });
  }

  Future<void> _delete(Todo todo, int index) async {
    setState(() => _todos.removeAt(index));
    await _api.deleteTodo(todo.id);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Задачу видалено'),
        duration: const Duration(seconds: 3),
        action: SnackBarAction(
          label: 'Скасувати',
          onPressed: () {
            setState(() => _todos.insert(index, todo));
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('TODO менеджер'),
        actions: [
          DropdownButton<String>(
            value: _filter,
            underline: const SizedBox(),
            items: [
              'Всі',
              'Виконані',
              'Активні',
            ].map((f) => DropdownMenuItem(value: f, child: Text(f))).toList(),
            onChanged: (v) => setState(() => _filter = v!),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8),
            child: TextField(
              decoration: const InputDecoration(
                hintText: 'Пошук по назві...',
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(vertical: 8),
              ),
              onChanged: (v) => setState(() => _search = v),
            ),
          ),
          Expanded(
            child: FutureBuilder<List<Todo>>(
              future: _future,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (snapshot.hasError) {
                  return ErrorDisplayWidget(
                    message: snapshot.error.toString(),
                    onRetry: _refresh,
                  );
                }
                final items = _filtered();
                if (items.isEmpty) {
                  return const Center(child: Text('Немає задач'));
                }
                return RefreshIndicator(
                  onRefresh: () async => _refresh(),
                  child: ListView.builder(
                    itemCount: items.length,
                    itemBuilder: (context, i) {
                      final todo = items[i];
                      final realIndex = _todos.indexOf(todo);
                      return Dismissible(
                        key: Key(todo.id.toString()),
                        direction: DismissDirection.endToStart,
                        background: Container(
                          color: Colors.red,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right: 16),
                          child: const Icon(Icons.delete, color: Colors.white),
                        ),
                        onDismissed: (_) => _delete(todo, realIndex),
                        child: ListTile(
                          leading: Checkbox(
                            value: todo.completed,
                            onChanged: (_) => _toggleCompleted(todo),
                          ),
                          title: Text(
                            todo.title,
                            style: TextStyle(
                              decoration: todo.completed
                                  ? TextDecoration.lineThrough
                                  : null,
                            ),
                          ),
                          subtitle: Text(
                            ApiService.getUkrainianName(todo.userId),
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.edit),
                            onPressed: () async {
                              await Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => CreateEditScreen(todo: todo),
                                ),
                              );
                              _refresh();
                            },
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CreateEditScreen()),
          );
          _refresh();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
