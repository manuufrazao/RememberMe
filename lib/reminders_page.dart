import 'package:flutter/material.dart';
import 'package:rememberme/routine_data.dart';
import 'package:rememberme/routine_shell.dart';
import 'package:rememberme/task_dialog.dart';

class RemindersPage extends StatefulWidget {
  const RemindersPage({super.key});

  @override
  State<RemindersPage> createState() => _RemindersPageState();
}

class _RemindersPageState extends State<RemindersPage> {
  Future<void> _addTask() async {
    final added = await showAddTaskDialog(context, initialDate: DateTime.now());
    if (added && mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final today = DateUtils.dateOnly(DateTime.now());
    final tasks =
        RoutineStore.tasks
            .where(
              (task) =>
                  !task.isDone &&
                  !DateUtils.dateOnly(task.date).isBefore(today),
            )
            .toList()
          ..sort((a, b) {
            final dateOrder = a.date.compareTo(b.date);
            if (dateOrder != 0) return dateOrder;
            return (a.time.hour * 60 + a.time.minute).compareTo(
              b.time.hour * 60 + b.time.minute,
            );
          });

    return RoutineShell(
      selectedIndex: 3,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
        children: [
          const Text(
            'Lembretes',
            style: TextStyle(
              color: routineInk,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Um toque gentil para lembrar do que importa.',
            style: TextStyle(color: routineMuted, fontSize: 14),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFE9F0FF),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: routineBorder),
            ),
            child: const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.notifications_active_outlined, color: routineBlue),
                SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'Seus compromissos aparecem aqui para você acompanhar o dia com calma.',
                    style: TextStyle(
                      color: routineInk,
                      height: 1.45,
                      fontSize: 14,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Próximos compromissos',
                  style: TextStyle(
                    color: routineInk,
                    fontSize: 18,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              IconButton(
                tooltip: 'Adicionar compromisso',
                onPressed: _addTask,
                icon: const Icon(Icons.add_circle_rounded, color: routineBlue),
              ),
            ],
          ),
          if (tasks.isEmpty)
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: routineBorder),
              ),
              child: const Text(
                'Tudo em dia! Adicione um compromisso para criar um lembrete.',
                style: TextStyle(color: routineMuted, height: 1.45),
              ),
            )
          else
            ...tasks.map((task) {
              final isToday = DateUtils.isSameDay(task.date, today);
              final dateLabel = isToday
                  ? 'Hoje'
                  : '${task.date.day}/${task.date.month}';
              return Card(
                elevation: 0,
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 10),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: const BorderSide(color: routineBorder),
                ),
                child: ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 5,
                  ),
                  leading: Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: const Color(0xFFEEF3FF),
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: const Icon(
                      Icons.notifications_none_rounded,
                      color: routineBlue,
                    ),
                  ),
                  title: Text(
                    task.title,
                    style: const TextStyle(
                      color: routineInk,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '$dateLabel  ·  ${RoutineStore.formatTime(task.time)}  ·  ${task.category}',
                    style: const TextStyle(color: routineMuted),
                  ),
                  trailing: IconButton(
                    tooltip: 'Marcar como concluído',
                    onPressed: () => setState(() => task.isDone = true),
                    icon: const Icon(
                      Icons.check_circle_outline_rounded,
                      color: routineMuted,
                    ),
                  ),
                ),
              );
            }),
        ],
      ),
    );
  }
}
