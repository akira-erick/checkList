import 'package:checklist/database/database_helper.dart';
import 'package:checklist/models/check_list_item.dart';
import 'package:flutter/material.dart';

class TaskDetailsScreen extends StatefulWidget {
  final ChecklistItem? task;

  const TaskDetailsScreen({
    super.key,
    this.task,
  });

  @override
  State<TaskDetailsScreen> createState() => _TaskDetailsScreenState();
}

class _TaskDetailsScreenState extends State<TaskDetailsScreen> {
  late TextEditingController titleController;
  late TextEditingController descriptionController;

  @override
  void initState() {
    super.initState();

    titleController = TextEditingController(
      text: widget.task?.title ?? '',
    );

    descriptionController = TextEditingController(
      text: widget.task?.description ?? '',
    );
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Task Details'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            TextField(
              controller: titleController,
              readOnly: false,
              decoration: const InputDecoration(
                labelText: 'Title',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              readOnly: false,
              maxLines: 5,
              decoration: const InputDecoration(
                labelText: 'Description',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(
              height: 16,
            ),
            ElevatedButton(
              onPressed: () {
                final task = ChecklistItem(
                  id: widget.task?.id,
                  title: titleController.text,
                  description: descriptionController.text,
                  checkedAt: widget.task?.checkedAt,
                );

                Navigator.pop(context, task);
              },
              child: const Text('Save'),
            )
          ],
        ),
      ),
    );
  }
}
