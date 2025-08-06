import 'package:bloc/bloc.dart';
import 'package:flutter_bloc_demo/models/task.dart';
import 'package:meta/meta.dart';

part 'home_task_event.dart';
part 'home_task_state.dart';

//TODO 1: Responsabilidades: 
//TODO 1.1 Bloc  	Contiene la lógica del negocio y reacciona a eventos
class HomeTaskBloc extends Bloc<HomeTaskEvent, HomeTaskState> {
  HomeTaskBloc() : super(const HomeTaskState([])) { 
    on<LoadTasks>((event, emit) {
      emit(const HomeTaskState([]));
    });

    on<AddTaskToList>((event, emit) {
      final updatedTasks = List.of(state.tasks)..add(event.task);
      emit(HomeTaskState(updatedTasks));
    });
  }
}
