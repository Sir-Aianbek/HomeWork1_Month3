import 'package:flutter/material.dart';
import 'package:todo_list_06flu/add/add_page.dart';
import 'package:todo_list_06flu/models/todo.dart';

// ══════════════════════════════════════════════════════════════
// ГЛАВНЫЙ ЭКРАН — список задач
// StatefulWidget — потому что список задач меняется (добавляются новые)
// ══════════════════════════════════════════════════════════════
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Список всех задач — изменяемое состояние экрана
  final List<Todo> _todos = [];

  // ── ПЕРЕХОД НА ЭКРАН ДОБАВЛЕНИЯ ────────────────────────────
  void _navigateToAddPage() async {
    // await ждёт пока пользователь вернётся с экрана добавления
    // result — текст, переданный через Navigator.pop на AddPage
    final result = await Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const AddPage()),
    );

    // Если пользователь нажал «Сохранить» с непустым текстом
    if (result != null && result is String && result.isNotEmpty) {
      setState(() {
        // ВАЖНО по заданию: новая задача добавляется В НАЧАЛО списка
        // insert(0, ...) вставляет элемент на позицию 0 (самый верх)
        // От нового к старому
        _todos.insert(0, Todo(title: result));
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FB), // Светлый фон

      // ── AppBar ──────────────────────────────────────────────
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Мои задачи',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      // ── Тело: либо заглушка, либо список ───────────────────
      body: _todos.isEmpty
          // Если задач нет — показываем приветственную заглушку
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.checklist_rounded,
                    size: 80,
                    color: Colors.deepPurple.shade200,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Пока нет задач',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.grey.shade600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Нажмите + чтобы добавить',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade400,
                    ),
                  ),
                ],
              ),
            )
          // Если есть задачи — строим список через ListView.builder
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _todos.length,
              itemBuilder: (context, index) {
                final todo = _todos[index];
                // Каждая задача — карточка
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: Colors.deepPurple.shade100,
                      child: const Icon(
                        Icons.task_alt,
                        color: Colors.deepPurple,
                      ),
                    ),
                    title: Text(
                      todo.title,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                );
              },
            ),

      // ── Кнопка добавления задачи ───────────────────────────
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToAddPage,
        backgroundColor: Colors.deepPurple,
        tooltip: 'Добавить задачу',
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }
}
