import 'package:flutter/material.dart';
import 'package:rememberme/app_routes.dart';
import 'package:rememberme/routine_data.dart';
import 'package:rememberme/routine_shell.dart';
import 'package:rememberme/task_dialog.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Future<void> _addTask() async {
    final added = await showAddTaskDialog(context, initialDate: DateTime.now());
    if (added && mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final tasks = RoutineStore.tasksFor(DateTime.now());
    return RoutineShell(
      selectedIndex: 0,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 26, 20, 30),
        children: [
          const Text(
            'SEU ESPAÇO DE ROTINA',
            style: TextStyle(
              color: routineBlue,
              fontSize: 12,
              fontWeight: FontWeight.w800,
              letterSpacing: 1.05,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Bom dia!',
            style: TextStyle(
              color: routineInk,
              fontSize: 35,
              height: 1.1,
              fontWeight: FontWeight.w800,
              letterSpacing: -1.1,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'Organize seu dia e siga no seu ritmo.',
            style: TextStyle(color: routineMuted, fontSize: 16),
          ),
          const SizedBox(height: 25),
          Container(
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: routineBorder),
            ),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 10),
              child: Column(
                children: [
                  Row(
                    children: [
                      Container(
                        width: 40,
                        height: 40,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEF3FF),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Icon(
                          Icons.calendar_month_rounded,
                          color: routineBlue,
                          size: 21,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Compromissos de hoje',
                              style: TextStyle(
                                color: routineInk,
                                fontWeight: FontWeight.w700,
                                fontSize: 17,
                              ),
                            ),
                            Text(
                              '${tasks.length} ${tasks.length == 1 ? 'compromisso' : 'compromissos'}',
                              style: const TextStyle(
                                color: routineMuted,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton.filledTonal(
                        tooltip: 'Adicionar compromisso',
                        onPressed: _addTask,
                        style: IconButton.styleFrom(
                          backgroundColor: const Color(0xFFE2E6FA),
                          foregroundColor: routineInk,
                        ),
                        icon: const Icon(Icons.add_rounded),
                      ),
                    ],
                  ),
                  const Divider(height: 20, color: routineBorder),
                  if (tasks.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 22),
                      child: Text(
                        'Seu dia está livre por enquanto.',
                        style: TextStyle(color: routineMuted),
                      ),
                    )
                  else
                    ...tasks.map(
                      (task) => _TaskRow(
                        task: task,
                        onChanged: (value) =>
                            setState(() => task.isDone = value),
                        onDelete: () =>
                            setState(() => RoutineStore.tasks.remove(task)),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          TextButton.icon(
            onPressed: () => Navigator.pushNamed(context, AppRoutes.calendario),
            icon: const Icon(Icons.arrow_forward_rounded, size: 18),
            label: const Text('Ver minha rotina no calendário'),
            style: TextButton.styleFrom(
              foregroundColor: routineBlue,
              alignment: Alignment.centerLeft,
            ),
          ),
        ],
      ),
    );
  }
}

class _TaskRow extends StatelessWidget {
  const _TaskRow({
    required this.task,
    required this.onChanged,
    required this.onDelete,
  });

  final RoutineTask task;
  final ValueChanged<bool> onChanged;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Checkbox(
              value: task.isDone,
              onChanged: (value) => onChanged(value ?? false),
              activeColor: routineBlue,
              side: const BorderSide(color: routineMuted, width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            Expanded(
              child: GestureDetector(
                onTap: () => onChanged(!task.isDone),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      task.title,
                      style: TextStyle(
                        color: routineInk,
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        decoration: task.isDone
                            ? TextDecoration.lineThrough
                            : null,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      '${RoutineStore.formatTime(task.time)}  ·  ${task.category}',
                      style: const TextStyle(color: routineMuted, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ),
            PopupMenuButton<String>(
              tooltip: 'Opções do compromisso',
              icon: const Icon(Icons.more_vert_rounded, color: routineMuted),
              onSelected: (value) {
                if (value == 'delete') onDelete();
              },
              itemBuilder: (context) => const [
                PopupMenuItem(
                  value: 'delete',
                  child: Text('Excluir compromisso'),
                ),
              ],
            ),
          ],
        ),
        const Divider(height: 1, color: routineBorder),
      ],
    );
  }
}
