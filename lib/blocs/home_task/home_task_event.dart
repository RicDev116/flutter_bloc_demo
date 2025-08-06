part of 'home_task_bloc.dart';

// TODO 1.2 Event : Representa acciones del usuario o del sistema

@immutable
sealed class HomeTaskEvent {}

class LoadTasks extends HomeTaskEvent {}

class AddTaskToList extends HomeTaskEvent {
  final Task task;
  AddTaskToList(this.task);
}
