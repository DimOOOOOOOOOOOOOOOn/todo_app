import '../models/todo.dart';
import '../models/user.dart';

class ApiService {
  static const Map<int, String> _ukrainianNames = {
    1: 'Олександр Шевченко',
    2: 'Марія Коваленко',
    3: 'Іван Мельник',
    4: 'Наталія Бондаренко',
    5: 'Андрій Ткаченко',
    6: 'Олена Кравченко',
    7: 'Сергій Поліщук',
    8: 'Тетяна Савченко',
    9: 'Дмитро Лисенко',
    10: 'Ірина Павленко',
  };

  static const List<Map<String, dynamic>> _mockTodos = [
    {
      'id': 1,
      'userId': 1,
      'title': 'Купити продукти в супермаркеті',
      'completed': false,
    },
    {'id': 2, 'userId': 1, 'title': 'Зателефонувати лікарю', 'completed': true},
    {
      'id': 3,
      'userId': 1,
      'title': 'Здати звіт до кінця тижня',
      'completed': false,
    },
    {
      'id': 4,
      'userId': 1,
      'title': 'Записатися на техогляд авто',
      'completed': true,
    },
    {
      'id': 5,
      'userId': 1,
      'title': 'Оплатити комунальні послуги',
      'completed': false,
    },
    {
      'id': 6,
      'userId': 2,
      'title': 'Підготувати презентацію для клієнта',
      'completed': false,
    },
    {
      'id': 7,
      'userId': 2,
      'title': 'Замовити торт на день народження',
      'completed': true,
    },
    {
      'id': 8,
      'userId': 2,
      'title': 'Забрати посилку з нової пошти',
      'completed': false,
    },
    {
      'id': 9,
      'userId': 2,
      'title': 'Записати дітей у секцію',
      'completed': true,
    },
    {
      'id': 10,
      'userId': 2,
      'title': 'Прочитати книгу до кінця місяця',
      'completed': false,
    },
    {
      'id': 11,
      'userId': 3,
      'title': 'Полагодити кран у ванній',
      'completed': true,
    },
    {'id': 12, 'userId': 3, 'title': 'Написати резюме', 'completed': false},
    {
      'id': 13,
      'userId': 3,
      'title': 'Пройти курс з програмування',
      'completed': false,
    },
    {
      'id': 14,
      'userId': 3,
      'title': 'Зробити прибирання на балконі',
      'completed': true,
    },
    {
      'id': 15,
      'userId': 3,
      'title': 'Відновити закордонний паспорт',
      'completed': false,
    },
    {
      'id': 16,
      'userId': 4,
      'title': 'Придбати подарунок колезі',
      'completed': false,
    },
    {
      'id': 17,
      'userId': 4,
      'title': 'Зареєструватися на конференцію',
      'completed': true,
    },
    {
      'id': 18,
      'userId': 4,
      'title': 'Перевірити пошту та відповісти',
      'completed': false,
    },
    {
      'id': 19,
      'userId': 4,
      'title': 'Скласти план на наступний тиждень',
      'completed': true,
    },
    {
      'id': 20,
      'userId': 4,
      'title': 'Зробити зарядку вранці',
      'completed': false,
    },
    {
      'id': 21,
      'userId': 5,
      'title': 'Оновити програмне забезпечення',
      'completed': true,
    },
    {
      'id': 22,
      'userId': 5,
      'title': 'Зустрітися з командою о 10:00',
      'completed': false,
    },
    {
      'id': 23,
      'userId': 5,
      'title': 'Підготувати технічне завдання',
      'completed': false,
    },
    {
      'id': 24,
      'userId': 5,
      'title': 'Перевірити баги в застосунку',
      'completed': true,
    },
    {'id': 25, 'userId': 5, 'title': 'Задокументувати API', 'completed': false},
    {
      'id': 26,
      'userId': 6,
      'title': 'Замовити квіти для мами',
      'completed': true,
    },
    {
      'id': 27,
      'userId': 6,
      'title': 'Сходити на виставу в театр',
      'completed': false,
    },
    {
      'id': 28,
      'userId': 6,
      'title': 'Відправити листа партнерам',
      'completed': false,
    },
    {
      'id': 29,
      'userId': 6,
      'title': 'Підписати договір з клієнтом',
      'completed': true,
    },
    {
      'id': 30,
      'userId': 6,
      'title': 'Поповнити мобільний рахунок',
      'completed': false,
    },
    {'id': 31, 'userId': 7, 'title': 'Налаштувати сервер', 'completed': false},
    {
      'id': 32,
      'userId': 7,
      'title': 'Зробити резервну копію бази даних',
      'completed': true,
    },
    {
      'id': 33,
      'userId': 7,
      'title': 'Провести співбесіду з кандидатом',
      'completed': false,
    },
    {
      'id': 34,
      'userId': 7,
      'title': 'Переглянути пул-реквести',
      'completed': true,
    },
    {'id': 35, 'userId': 7, 'title': 'Написати юніт-тести', 'completed': false},
    {'id': 36, 'userId': 8, 'title': 'Оформити відпустку', 'completed': false},
    {'id': 37, 'userId': 8, 'title': 'Купити авіаквитки', 'completed': true},
    {'id': 38, 'userId': 8, 'title': 'Забронювати готель', 'completed': false},
    {
      'id': 39,
      'userId': 8,
      'title': 'Підготувати документи для візи',
      'completed': false,
    },
    {'id': 40, 'userId': 8, 'title': 'Зібрати валізу', 'completed': true},
    {
      'id': 41,
      'userId': 9,
      'title': 'Пройти медичний огляд',
      'completed': true,
    },
    {
      'id': 42,
      'userId': 9,
      'title': 'Здати аналізи в лабораторії',
      'completed': false,
    },
    {'id': 43, 'userId': 9, 'title': 'Оновити страховку', 'completed': false},
    {
      'id': 44,
      'userId': 9,
      'title': 'Записатися до стоматолога',
      'completed': true,
    },
    {
      'id': 45,
      'userId': 9,
      'title': 'Купити ліки в аптеці',
      'completed': false,
    },
    {
      'id': 46,
      'userId': 10,
      'title': 'Скласти бюджет на місяць',
      'completed': false,
    },
    {
      'id': 47,
      'userId': 10,
      'title': 'Перевірити банківські виписки',
      'completed': true,
    },
    {'id': 48, 'userId': 10, 'title': 'Сплатити податки', 'completed': false},
    {
      'id': 49,
      'userId': 10,
      'title': 'Відкрити депозит у банку',
      'completed': true,
    },
    {
      'id': 50,
      'userId': 10,
      'title': 'Проконсультуватися з бухгалтером',
      'completed': false,
    },
  ];

  // Локальна копія для імітації CRUD
  static final List<Todo> _todos = _mockTodos
      .map((e) => Todo.fromJson(e))
      .toList();
  static int _nextId = 51;

  static String getUkrainianName(int userId) {
    return _ukrainianNames[userId] ?? 'Користувач #$userId';
  }

  Future<List<Todo>> getTodos() async {
    await Future.delayed(const Duration(milliseconds: 300));
    return List.from(_todos);
  }

  Future<List<Todo>> getTodosByUser(int userId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _todos.where((t) => t.userId == userId).toList();
  }

  Future<List<User>> getUsers() async {
    return List.generate(
      10,
      (i) => User(
        id: i + 1,
        name: _ukrainianNames[i + 1]!,
        email:
            '${_ukrainianNames[i + 1]!.split(' ')[0].toLowerCase()}@example.com',
      ),
    );
  }

  Future<Todo> createTodo(Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final todo = Todo(
      id: _nextId++,
      userId: data['userId'],
      title: data['title'],
      completed: data['completed'] ?? false,
    );
    _todos.add(todo);
    return todo;
  }

  Future<Todo> updateTodo(int id, Map<String, dynamic> data) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final i = _todos.indexWhere((t) => t.id == id);
    if (i != -1) {
      final updated = Todo(
        id: id,
        userId: data['userId'],
        title: data['title'],
        completed: data['completed'] ?? false,
      );
      _todos[i] = updated;
      return updated;
    }
    throw Exception('Задачу не знайдено');
  }

  Future<void> toggleCompleted(int id, bool completed) async {
    await Future.delayed(const Duration(milliseconds: 200));
    final i = _todos.indexWhere((t) => t.id == id);
    if (i != -1) {
      final t = _todos[i];
      _todos[i] = Todo(
        id: t.id,
        userId: t.userId,
        title: t.title,
        completed: completed,
      );
    }
  }

  Future<void> deleteTodo(int id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    _todos.removeWhere((t) => t.id == id);
  }
}
