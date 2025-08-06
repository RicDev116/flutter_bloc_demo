import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/task_form/task_form_bloc.dart';

class ShowTaskView extends StatelessWidget {
  const ShowTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detalle de Tarea')),
      // TODO 3.2 : Como blocProvider ya creo TaskFormBloc, no hace falta volverlo a crear,
      // !se podria crear también aquí 
      // TODO 3.3 BlocBuilder escucha sus estados para redibujar la UI
      body: BlocBuilder<TaskFormBloc, TaskFormState>(
        builder: (context, state) {

          // TODO 3.3 se usa read para instancia el bloc 
          // !Si no usas BlocProvider, el BlocBuilder no tiene de dónde obtener el bloc.
          // !Si no usas BlocBuilder, la UI no responde a cambios de estado.
          final bloc = context.read<TaskFormBloc>();

          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Título:",
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 4),
                Text(state.title),
                const SizedBox(height: 20),
                Text("Color:",
                    style: Theme.of(context).textTheme.titleMedium),
                const SizedBox(height: 8),
                CircleAvatar(
                  radius: 20,
                  backgroundColor:
                      state.colorOptions[state.selectedColorIndex],
                ),
                const SizedBox(height: 40),

                // Simulación de edición simple
                const Text("Editar título:"),
                TextField(
                  decoration: const InputDecoration(hintText: "Nuevo título"),
                  onSubmitted: (newTitle) {
                    bloc.add(UpdateTitle(newTitle));
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
