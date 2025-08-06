import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/blocs/home_task/home_task_bloc.dart';
import 'package:flutter_bloc_demo/views/home_task_view.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    // TODO 6: MultiBlocProvider: Permite inyectar 
    // varios blocs globales al inicio de la app, para que estén disponibles en todo el árbol de widgets.
    // Ideal para blocs que representan estado global compartido, como login, temas, idioma, o una lista de tareas.
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeTaskBloc()..add(LoadTasks())),// disparando estado inicial
      ],
      child: const MaterialApp(
        home: HomeTaskView(),
      ),
    );
  }
}
