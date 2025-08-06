part of 'home_task_bloc.dart';

// TODO 1.3 State	Representa cómo se debe ver la UI en ese momento

class HomeTaskState {
  final List<Task> tasks;
  const HomeTaskState(this.tasks);
}

// @immutable
// sealed class HomeTaskState {
//   final List<Task> tasks;
//   const HomeTaskState(this.tasks);
// }

// final class HomeTaskInitial extends HomeTaskState {
//   const HomeTaskInitial() : super(const []);
// }

// final class HomeTaskLoaded extends HomeTaskState {
//   const HomeTaskLoaded(super.tasks);
// }

// final class HomeTaskLoading extends HomeTaskState {
//   const HomeTaskLoading(super.tasks);
// }
