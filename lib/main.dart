import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  final List<String> tasklist = [];
  final TextEditingController textController = TextEditingController();

  void _addTask() {
    final task = textController.text.trim();
    if (task.isEmpty) return;

    setState(() {
      tasklist.add(task);
      textController.clear();
    });
  }

  @override
  void dispose() {
    textController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            "TO DO LIST",
            style: TextStyle(fontFamily: 'gtafont'),
          ),
          backgroundColor: Colors.lightBlueAccent,
          centerTitle: true,
        ),
        body: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.all(10),
                    child: TextField(
                      controller: textController,
                      onSubmitted: (_) => _addTask(),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        label: Text("Enter a Task"),
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: MaterialButton(
                    color: Colors.white,
                    height: 50,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                    onPressed: _addTask,
                    child: const Text("Add"),
                  ),
                ),
              ],
            ),
            Expanded(
              child: tasklist.isEmpty
                  ? const Center(child: Text("No tasks added yet"))
                  : ListView.builder(
                      itemCount: tasklist.length,
                      itemBuilder: (context, index) {
                        return Row(
                          children: [
                            Expanded(
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                child: Text(tasklist[index]),
                              ),
                            ),
                            MaterialButton(
                              onPressed: () {
                                setState(() {
                                  tasklist.removeAt(index);
                                });
                              },
                              child: const Icon(
                                Icons.delete,
                                color: Colors.redAccent,
                              ),
                            ),
                          ],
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
