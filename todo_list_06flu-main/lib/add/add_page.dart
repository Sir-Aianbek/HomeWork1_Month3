import 'package:flutter/material.dart';

// ══════════════════════════════════════════════════════════════
// ЭКРАН ДОБАВЛЕНИЯ ЗАДАЧИ
// StatefulWidget — хранит контроллер текстового поля
// ══════════════════════════════════════════════════════════════
class AddPage extends StatefulWidget {
  const AddPage({super.key});

  @override
  State<AddPage> createState() => _AddPageState();
}

class _AddPageState extends State<AddPage> {
  // Контроллер для чтения текста из поля ввода
  final TextEditingController _controller = TextEditingController();

  // Освобождаем контроллер при уничтожении экрана
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  // ── СОХРАНЕНИЕ ЗАДАЧИ ──────────────────────────────────────
  void _saveTodo() {
    // trim() убирает пробелы по краям
    final text = _controller.text.trim();

    // Не сохраняем пустую задачу
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Введите название задачи')),
      );
      return;
    }

    // Navigator.pop возвращает текст на главный экран (HomePage)
    // Этот текст придёт как result в _navigateToAddPage()
    Navigator.pop(context, text);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F5FB),

      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        title: const Text(
          'Новая задача',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white), // Белая стрелка назад
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── Поле ввода названия задачи ──────────────────
            TextField(
              controller: _controller,
              autofocus: true, // Клавиатура открывается сразу
              maxLines: 3,
              decoration: InputDecoration(
                labelText: 'Введите название задачи',
                labelStyle: const TextStyle(color: Colors.deepPurple),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: const BorderSide(
                    color: Colors.deepPurple,
                    width: 2,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),

            // ── Кнопка «Сохранить» ──────────────────────────
            ElevatedButton(
              onPressed: _saveTodo,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.deepPurple,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                'Сохранить',
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
