import 'package:taskflow/features/tasks/data/task_repository.dart';
import 'package:taskflow/features/tasks/domain/task.dart';

class FakeTaskRepository implements TaskRepository {
  FakeTaskRepository(this.items, {this.error});

  final List<Task> items;
  final Exception? error;

  @override
  Future<List<Task>> getTasks() async {
    if (error != null) throw error!;
    return List.of(items);
  }

  @override
  void save(Task task) {
    final index = items.indexWhere((item) => item.id == task.id);
    if (index >= 0) items[index] = task;
  }

  @override
  Future<Task> createTask(
    String title,
    String description,
    String priority,
  ) async {
    if (error != null) throw error!;
    final task = Task(
      id: items.length + 1,
      title: title,
      description: description,
      priority: priority,
      isCompleted: false,
      userId: 1,
    );
    items.add(task);
    return task;
  }

  @override
  Future<void> updateTask(Task task) async {
    if (error != null) throw error!;
    save(task);
  }

  @override
  Future<void> deleteTask(int id) async {
    if (error != null) throw error!;
    items.removeWhere((t) => t.id == id);
  }
}
