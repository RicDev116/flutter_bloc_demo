
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc_demo/blocs/home_task/home_task_bloc.dart';
import 'package:flutter_bloc_demo/models/task.dart';

part 'task_form_event.dart';
part 'task_form_state.dart';

class TaskFormBloc extends Bloc<TaskFormEvent, TaskFormState> {

  final HomeTaskBloc homeBloc;
  
  TaskFormBloc(this.homeBloc) : super(TaskFormState.initial()) {

    on<UpdateTitle>((event, emit) {
      emit(state.copyWith(title: event.title, submitted: false));
    });
    // TODO 5.1 emit() dentro del bloc actualiza el estado para que lo reciba la UI
    on<SelectColor>((event, emit) {
      // 
      emit(state.copyWith(selectedColorIndex: event.colorIndex, submitted: false));
    });

    on<SubmitTask>((event, emit) { // TODO 2.2: El bloc procesa y emite un nuevo estado 
      final task = Task(
        title: state.title,
        color: state.colorOptions[state.selectedColorIndex],
      );
      homeBloc.add(AddTaskToList(task));
      emit(state.copyWith(submitted: true));
    });    
  }
  

}
extension TaskFormBlocExtension on TaskFormBloc {
  TaskFormBloc copyWithTask(Task task) {
    final index = state.colorOptions.indexOf(task.color);
    final newState = state.copyWith(
      title: task.title,
      selectedColorIndex: index >= 0 ? index : 0,
    );
    emit(newState);
    return this;
  }
}

