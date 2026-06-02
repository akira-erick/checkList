import 'package:checklist/database/database_helper.dart';
import 'package:checklist/models/check_list_item.dart';
import 'package:checklist/screens/task_details_screen.dart';
import 'package:flutter/material.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  List<ChecklistItem> items = [];

  @override
  void initState() {
    super.initState();
    loadItems();
  }

  Future<void> loadItems() async {
    final data = await DatabaseHelper.instance.readAllItems();

    setState(() {
      items = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Checklist'),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final item = items[index];

          return Dismissible(
            key: ValueKey(item.id),
            direction: DismissDirection.endToStart,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 20),
              child: const Icon(
                Icons.delete,
                color: Colors.white,
              ),
            ),
            onDismissed: (direction) async {
              await DatabaseHelper.instance.deleteItem(item.id!);

              setState(() {
                items.removeAt(index);
              });
            },
            child: ListTile(
              title: Text(item.title),
              subtitle: Text(item.description),
              onTap: () async {
                final updatedTask = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => TaskDetailsScreen(task: item),
                  ),
                );

                if (updatedTask != null) {
                  await DatabaseHelper.instance.updateItem(updatedTask);

                  setState(() {
                    items[index] = updatedTask;
                  });
                }
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final newTask = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const TaskDetailsScreen(),
            ),
          );

          if (newTask != null) {
            final id = await DatabaseHelper.instance.createItem(newTask);

            final itemWithId = ChecklistItem(
              id: id,
              title: newTask.title,
              description: newTask.description,
              checkedAt: newTask.checkedAt,
            );

            setState(() {
              items.add(itemWithId);
            });
          }
        },
      ),
    );
  }
}
