part of 'task_form_bloc.dart';

abstract class TaskFormEvent {}

class UpdateTitle extends TaskFormEvent {
  final String title;
  UpdateTitle(this.title);
}

class SelectColor extends TaskFormEvent {
  final int colorIndex;
  SelectColor(this.colorIndex);
}

class SubmitTask extends TaskFormEvent {}