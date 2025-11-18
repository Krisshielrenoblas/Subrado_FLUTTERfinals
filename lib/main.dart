import 'package:flutter/material.dart';

// Define constants for common spacing values
const double kSpacingSmall = 8.0;
const double kSpacingMedium = 16.0;

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'CC 302 Final Project',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: MainScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

// ✓ Stateful or Stateless Widget
class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final List<Widget> _pages = [HomePage(), ProfilePage(), TasksPage()];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // ✓ Colors, Fonts, Buttons, Icons, Images, and Seats
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('My Flutter App', style: TextStyle(fontSize: 20)),
            Text('CC 302 Final Project', style: TextStyle(fontSize: 12)),
          ],
        ),
        backgroundColor: Colors.blue[700], // ✓ Colors
      ),
      body: _pages[_currentIndex],
      // ✓ AppBar, BottomAppBar
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          // ✓ Icons
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: 'Tasks'),
        ],
      ),
    );
  }
}

// ✓ Stateful or Stateless Widget
class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int count = 0;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        // ✓ Containers, Padding, Margin, Rows & Columns
        padding: const EdgeInsets.all(kSpacingMedium), // ✓ Padding
        child: Column(
          // ✓ Rows & Columns
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ✓ Fonts
            const Text('Welcome Home! 🏠',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: kSpacingMedium),
            // ✓ Card Widget
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    const Text('Counter App',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: kSpacingMedium),
                    // ✓ Colors, Fonts
                    Text('$count',
                        style: const TextStyle(
                            fontSize: 48,
                            fontWeight: FontWeight.bold,
                            color: Colors.blue)),
                    const SizedBox(height: kSpacingMedium),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // ✓ Buttons, ✓ Passing Functions or Providers
                        ElevatedButton(
                          onPressed: () => setState(() => count--),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red), // ✓ Colors
                          child: const Text('-'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () => setState(() => count = 0),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.grey),
                          child: const Text('Reset'),
                        ),
                        const SizedBox(width: 12),
                        ElevatedButton(
                          onPressed: () => setState(() => count++),
                          style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green),
                          child: const Text('+'),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: kSpacingMedium),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(kSpacingMedium),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Expanded Widgets',
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        // ✓ Expanded Widget
                        Expanded(
                          child: Container(
                            // ✓ Containers
                            height: 100,
                            decoration: BoxDecoration(
                                color: Colors.blue[200],
                                borderRadius: BorderRadius.circular(8)),
                            child: const Center(
                                child: Text('Box 1',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                          ),
                        ),
                        // Line 163/176 Fix: Replaced '😎' with kSpacingSmall and added the missing closing parenthesis ')' for the SizedBox.
                        SizedBox(width: kSpacingSmall), // ✓ Margin (spacing)
                        Expanded(
                          child: Container(
                            height: 100,
                            decoration: BoxDecoration(
                                color: Colors.green[200],
                                borderRadius: BorderRadius.circular(8)),
                            child: const Center(
                                child: Text('Box 2',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                          ),
                        ),
                        // Line 176 Fix: Replaced '😎' with kSpacingSmall and added the missing closing parenthesis ')' for the SizedBox.
                        SizedBox(width: kSpacingSmall),
                        Expanded(
                          child: Container(
                            height: 100,
                            decoration: BoxDecoration(
                                color: Colors.yellow[200],
                                borderRadius: BorderRadius.circular(8)),
                            child: const Center(
                                child: Text('Box 3',
                                    style: TextStyle(
                                        fontWeight: FontWeight.bold))),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ✓ Stateful or Stateless Widget
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(kSpacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('My Profile 👤',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: kSpacingMedium),
            // ✓ Card Widget, ListTile
            Card(
              elevation: 4,
              child: ListTile(
                // ✓ ListTile
                leading: CircleAvatar(
                    backgroundColor: Colors.blue,
                    child: const Text('JD', style: TextStyle(color: Colors.white))),
                title: const Text('John Doe',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                subtitle: const Text('john@example.com'),
              ),
            ),
            // Line 228 Fix: Replaced '😎' with kSpacingSmall and added the missing closing parenthesis ')' for the SizedBox.
            SizedBox(height: kSpacingSmall),
            Card(
              elevation: 2,
              child: ListTile(
                title: const Text('Edit Profile',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Update your information'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16), // ✓ Icons
              ),
            ),
            // Line 238 Fix: Replaced '😎' with kSpacingSmall and added the missing closing parenthesis ')' for the SizedBox.
            SizedBox(height: kSpacingSmall),
            Card(
              elevation: 2,
              child: ListTile(
                title: const Text('Privacy Settings',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Manage your privacy'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
            // Line 248 Fix: Replaced '😎' with kSpacingSmall and added the missing closing parenthesis ')' for the SizedBox.
            SizedBox(height: kSpacingSmall),
            Card(
              elevation: 2,
              child: ListTile(
                title: const Text('Notifications',
                    style: TextStyle(fontWeight: FontWeight.w600)),
                subtitle: const Text('Control your alerts'),
                trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ✓ Stateful or Stateless Widget
class TasksPage extends StatefulWidget {
  @override
  _TasksPageState createState() => _TasksPageState();
}

class _TasksPageState extends State<TasksPage> {
  // ✓ Managing Tasks/List (List)
  List<TodoItem> todos = [
    TodoItem(id: 1, text: 'Learn Flutter', done: false),
    TodoItem(id: 2, text: 'Build an app', done: false),
  ];
  final TextEditingController _controller = TextEditingController();

  // ✓ Passing Functions or Providers
  void addTodo() {
    if (_controller.text.isNotEmpty) {
      setState(() {
        todos.add(TodoItem(
            id: DateTime.now().millisecondsSinceEpoch,
            text: _controller.text,
            done: false));
        _controller.clear();
      });
    }
  }

  void toggleTodo(int id) {
    setState(() {
      final index = todos.indexWhere((todo) => todo.id == id);
      if (index != -1) todos[index].done = !todos[index].done;
    });
  }

  void deleteTodo(int id) {
    setState(() {
      todos.removeWhere((todo) => todo.id == id);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(kSpacingMedium),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('My Tasks ⚙️',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: kSpacingMedium),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(kSpacingMedium),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            decoration: const InputDecoration(
                              hintText: 'Add new task...',
                              border: OutlineInputBorder(),
                            ),
                            onSubmitted: (_) => addTodo(),
                          ),
                        ),
                        // Line 334 Fix: Replaced '😎' with kSpacingSmall and added the missing closing parenthesis ')' for the SizedBox.
                        SizedBox(width: kSpacingSmall),
                        // ✓ Buttons, Icons
                        ElevatedButton.icon(
                          onPressed: addTodo,
                          icon: const Icon(Icons.add),
                          label: const Text('Add'),
                        ),
                      ],
                    ),
                    const SizedBox(height: kSpacingMedium),
                    // ✓ Managing Tasks/List (List)
                    ...todos
                        .map((todo) => Container(
                              // Line 347 Fix: Replaced '😎' with kSpacingSmall
                              // Line 348 Fix: Padding is correctly a property of the Container, not part of EdgeInsets.only()
                              margin: const EdgeInsets.only(bottom: kSpacingSmall), // ✓ Margin
                              padding: const EdgeInsets.all(12), // ✓ Padding
                              decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(8)),
                              child: Row(
                                children: [
                                  Checkbox(
                                      value: todo.done,
                                      onChanged: (_) => toggleTodo(todo.id)),
                                  Expanded(
                                    child: Text(
                                      todo.text,
                                      style: TextStyle(
                                        decoration: todo.done
                                            ? TextDecoration.lineThrough
                                            : TextDecoration.none,
                                        color: todo.done
                                            ? Colors.grey
                                            : Colors.black,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                      icon: const Icon(Icons.delete, color: Colors.red),
                                      onPressed: () => deleteTodo(todo.id)),
                                ],
                              ),
                            ))
                        // Line 377 Fix: toList() is called on the Iterable result of the .map() operation.
                        .toList(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ✓ Passing Functions or Providers (using at least 3 values)
class TodoItem {
  final int id;
  final String text;
  bool done;
  TodoItem({required this.id, required this.text, required this.done});
}