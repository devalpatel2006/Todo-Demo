import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:todo_app/features/todo/bloc/todo_event.dart';
import 'package:todo_app/features/todo/bloc/todo_state.dart';
import 'package:todo_app/features/todo/data/repository/todo_repository.dart';

class TodoBloc extends Bloc<TodoEvent, TodoState> {
  final TodoRepository repo;

  TodoBloc(this.repo) : super(TodoInitial()) {
    on<LoadTodos>(_load);
    on<AddTodo>(_add);
    on<UpdateTodo>(_update);
    on<DeleteTodo>(_delete);
  }

  Future<void> _load(LoadTodos e, Emitter emit) async {
    emit(TodoLoading());
    final todos = await repo.getTodos();
    emit(TodoLoaded(todos));
  }

  Future<void> _add(AddTodo e, Emitter emit) async {
    if (state is TodoLoaded) {
      final todo = await repo.addTodo(e.title);
      emit(
        TodoLoaded([
          ...((state as TodoLoaded).todos),
          todo,
        ], message: 'Task added successfully.'),
      );
    }
  }

  Future<void> _update(UpdateTodo e, Emitter emit) async {
    final updated = await repo.updateTodo(e.todo);
    final list = (state as TodoLoaded).todos
        .map((t) => t.id == updated.id ? updated : t)
        .toList();
    emit(TodoLoaded(list, message: 'Task updated successfully.'));
  }

  Future<void> _delete(DeleteTodo e, Emitter emit) async {
    await repo.deleteTodo(e.id);
    emit(
      TodoLoaded(
        (state as TodoLoaded).todos.where((t) => t.id != e.id).toList(),
        message: "Task deleted successfully.",
      ),
    );
  }
}
