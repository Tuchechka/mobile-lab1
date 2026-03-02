import 'package:flutter/material.dart';

void main() {
  runApp(const MaterialApp(
    home: MyHomePage(),
  ));
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final TextEditingController _controller = TextEditingController();
  final List<int> _numbers = [];
  String _errorMessage = "";

  void _addNumber() {
    setState(() {
      String input = _controller.text;

      if (input == "Avada Kedavra") {
        _numbers.clear();
        _errorMessage = "";
        _controller.clear();
        return;
      }

      int? parsed = int.tryParse(input);
      if (parsed != null) {
        _numbers.add(parsed);
        _errorMessage = "";
        _controller.clear();
      } else {
        _errorMessage = "Це не число!";
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final Map<int, int> counts = {};
    for (int i = 0; i < _numbers.length; i++) {
      int n = _numbers[i];
      if (counts.containsKey(n)) {
        counts[n] = counts[n]! + 1;
      } else {
        counts[n] = 1;
      }
    }

    final List<int> sortedKeys = counts.keys.toList();
    sortedKeys.sort((a, b) => counts[b]!.compareTo(counts[a]!));

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nazarko Stat APP'),
        backgroundColor: Colors.orange,
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text('Статистика чисел', style: TextStyle(fontSize: 20)),
            ),
            for (int key in sortedKeys)
              ListTile(
                title: Text('Число: $key'),
                trailing: Text('Повторів: ${counts[key]}'),
              ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            TextField(
              controller: _controller,
              decoration: InputDecoration(
                labelText: 'Введіть число',
                errorText: _errorMessage.isEmpty ? null : _errorMessage,
                border: const OutlineInputBorder(),
              ),
              onSubmitted: (value) => _addNumber(),
            ),
            const SizedBox(height: 20),
            Text(
              'Всього введено: ${_numbers.length}',
              style: const TextStyle(fontSize: 18),
            ),
          ],
        ),
      ),
      floatingActionButton: Builder(
        builder: (context) => FloatingActionButton(
          onPressed: () {
            _addNumber();
            Scaffold.of(context).openDrawer();
          },
          child: const Icon(Icons.remove_red_eye),
        ),
      ),
    );
  }
}