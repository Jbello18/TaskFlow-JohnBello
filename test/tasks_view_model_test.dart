import 'package:flutter_test/flutter_test.dart';
import 'package:taskflow/core/task_failure.dart';
import 'package:taskflow/features/tasks/presentation/tasks_view_model.dart';
import 'fake_task_repository.dart';

void main() {
  test('lista vacía después de cargar cero tareas', () async {
    final model = TasksViewModel(FakeTaskRepository([]));

    await model.loadTasks();

    expect(model.isEmpty, isTrue);
    expect(model.errorMessage, isNull);
  });

  test('guarda mensaje comprensible cuando falla getTasks', () async {
    final repository = FakeTaskRepository(
      [],
      error: const TaskFailure('Revisa tu conexión a internet.'),
    );
    final model = TasksViewModel(repository);

    await model.loadTasks();

    expect(model.tasks, isEmpty);
    expect(model.errorMessage, 'Revisa tu conexión a internet.');
  });
}
