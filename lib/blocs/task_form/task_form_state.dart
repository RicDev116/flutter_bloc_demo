part of 'task_form_bloc.dart';

class TaskFormState {
  final String title;
  final int selectedColorIndex;
  final List<Color> colorOptions;
  final bool submitted;

  TaskFormState({
    required this.title,
    required this.selectedColorIndex,
    required this.colorOptions,
    this.submitted = false,
  });

  factory TaskFormState.initial() {
    return TaskFormState(
      title: '',
      selectedColorIndex: 0,
      colorOptions: [
        Colors.red,
        Colors.green,
        Colors.blue,
        Colors.orange,
        Colors.purple,
      ],
    );
  }

  TaskFormState copyWith({
    String? title,
    int? selectedColorIndex,
    bool? submitted,
  }) {
    return TaskFormState(
      title: title ?? this.title,
      selectedColorIndex: selectedColorIndex ?? this.selectedColorIndex,
      colorOptions: colorOptions,
      submitted: submitted ?? this.submitted,
    );
  }
}
