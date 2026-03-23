import 'package:flutter/material.dart';
import '../models/todo.dart';
import '../services/api_service.dart';

class CreateEditScreen extends StatefulWidget {
  final Todo? todo;
  const CreateEditScreen({super.key, this.todo});

  @override
  State<CreateEditScreen> createState() => _CreateEditScreenState();
}

class _CreateEditScreenState extends State<CreateEditScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  int _userId = 1;
  bool _completed = false;
  bool _loading = false;
  final ApiService _api = ApiService();

  bool get _isEditing => widget.todo != null;

  @override
  void initState() {
    super.initState();
    if (_isEditing) {
      _titleController.text = widget.todo!.title;
      _userId = widget.todo!.userId;
      _completed = widget.todo!.completed;
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _loading = true);

    final data = {
      'title': _titleController.text.trim(),
      'userId': _userId,
      'completed': _completed,
    };

    try {
      if (_isEditing) {
        await _api.updateTodo(widget.todo!.id, data);
      } else {
        await _api.createTodo(data);
      }
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEditing ? 'Задачу оновлено' : 'Задачу створено'),
        ),
      );
      Navigator.pop(context);
    } catch (e) {
      setState(() => _loading = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('Помилка: $e')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_isEditing ? 'Редагувати задачу' : 'Нова задача'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Назва задачі',
                  border: OutlineInputBorder(),
                ),
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Введіть назву' : null,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<int>(
                value: _userId,
                decoration: const InputDecoration(
                  labelText: 'Користувач',
                  border: OutlineInputBorder(),
                ),
                items: List.generate(10, (i) => i + 1)
                    .map(
                      (id) => DropdownMenuItem<int>(
                        value: id,
                        child: Text(ApiService.getUkrainianName(id)),
                      ),
                    )
                    .toList(),
                onChanged: (v) => setState(() => _userId = v!),
              ),
              const SizedBox(height: 8),
              SwitchListTile(
                title: const Text('Виконано'),
                value: _completed,
                onChanged: (v) => setState(() => _completed = v),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: ElevatedButton(
                  onPressed: _loading ? null : _submit,
                  child: _loading
                      ? const CircularProgressIndicator(color: Colors.white)
                      : Text(_isEditing ? 'Зберегти' : 'Створити'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
