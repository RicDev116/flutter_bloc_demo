import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_bloc_demo/blocs/task_form/task_form_bloc.dart';
import 'package:flutter_bloc_demo/views/show_task_view.dart';
import '../blocs/home_task/home_task_bloc.dart';
import 'add_task_view.dart';

class HomeTaskView extends StatelessWidget {
  const HomeTaskView({super.key});

  @override
  Widget build(BuildContext context) {

    // TODO 7: context.watch: Se usa para acceder al estado de un bloc de forma reactiva fuera de BlocBuilder
    // si el estado cambia ese widget completo se redibuja
    final taskCount = context.watch<HomeTaskBloc>().state.tasks.length;

    return Scaffold(
      appBar: AppBar(title: Text('Tareas ($taskCount)')),
      // TODO 4.1 BlocBuilder Redibuja UI cuando cambia el estado
      body: BlocBuilder<HomeTaskBloc, HomeTaskState>(
        builder: (context, state) {
          return ListView.builder(
            itemCount: state.tasks.length,
            itemBuilder: (_, i) {
              final task = state.tasks[i];
              return ListTile(
                title: Text(task.title),
                leading: CircleAvatar(backgroundColor: task.color),
                onTap: () {
                  final task = state.tasks[i];
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) {
                      // TODO 3: BlocBuilder y BlocProvider juntos 
                      return BlocProvider(
                        // TODO 3.1 : BlocProvider crea el bloc a usar
                        create: (_) => TaskFormBloc(context.read<HomeTaskBloc>()).copyWithTask(task),
                        child: const ShowTaskView(),
                      );
                    }),
                  );
                },
              );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (_) {
              return BlocProvider(
                create: (ctx) => TaskFormBloc(context.read<HomeTaskBloc>()),
                child: const AddTaskView(),
              );
            }),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
