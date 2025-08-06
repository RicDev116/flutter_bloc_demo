import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../blocs/task_form/task_form_bloc.dart';


class AddTaskView extends StatelessWidget {
  const AddTaskView({super.key});

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    // TODO 4  BlocConsumer y diferencia con BlocBuilder
    // TODO 4.2 BlocListener Reacciona a efectos secundarios (SnackBars, navegación)
    // todo 4.3 Hace ambas cosas en un solo widget
    return BlocConsumer<TaskFormBloc, TaskFormState>(
      listener: (context, state) {
        if (state.submitted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Tarea guardada')),
          );
          Navigator.pop(context);
        }
      },
      builder: (context, state) {
        final bloc = context.read<TaskFormBloc>();

        return Scaffold(
          appBar: AppBar(title: const Text('Agregar Tarea')),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: controller,
                  onChanged: (val) => bloc.add(UpdateTitle(val)),
                  decoration: const InputDecoration(labelText: 'Título de tarea'),
                ),
                const SizedBox(height: 20),
                const Text("Selecciona un color:"),
                Wrap(
                  spacing: 10,
                  children: List.generate(state.colorOptions.length, (i) {
                    final isSelected = i == state.selectedColorIndex;
                    return GestureDetector(
                      // TODO 5.0 add() permite que la UI dispare una acción.
                      onTap: () => bloc.add(SelectColor(i)),
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        width: isSelected ? 40 : 30,
                        height: isSelected ? 40 : 30,
                        decoration: BoxDecoration(
                          color: state.colorOptions[i],
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.black26),
                        ),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () {
                    bloc.add(SubmitTask()); // TODO 2: Flujo
                    // TODO 2.1 Desde la UI se dispara un event con add
                  },
                  child: const Text('Guardar'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
