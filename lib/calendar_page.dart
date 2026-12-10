import 'package:flutter/material.dart';
import 'package:rememberme/routine_data.dart';
import 'package:rememberme/routine_shell.dart';
import 'package:rememberme/task_dialog.dart';

class CalendarPage extends StatefulWidget {
  const CalendarPage({super.key});

  @override
  State<CalendarPage> createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  DateTime _selectedDate = DateUtils.dateOnly(DateTime.now());
  late DateTime _visibleMonth = DateTime(
    _selectedDate.year,
    _selectedDate.month,
  );

  static const _months = [
    'janeiro',
    'fevereiro',
    'março',
    'abril',
    'maio',
    'junho',
    'julho',
    'agosto',
    'setembro',
    'outubro',
    'novembro',
    'dezembro',
  ];
  static const _weekdays = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];

  Future<void> _addTask() async {
    final added = await showAddTaskDialog(context, initialDate: _selectedDate);
    if (added && mounted) setState(() {});
  }

  void _changeMonth(int amount) {
    setState(() {
      _visibleMonth = DateTime(
        _visibleMonth.year,
        _visibleMonth.month + amount,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final firstOfMonth = DateTime(_visibleMonth.year, _visibleMonth.month);
    final offset = firstOfMonth.weekday - 1;
    final daysInMonth = DateUtils.getDaysInMonth(
      _visibleMonth.year,
      _visibleMonth.month,
    );
    final cellCount = ((offset + daysInMonth + 6) ~/ 7) * 7;
    final tasks = RoutineStore.tasksFor(_selectedDate);

    return RoutineShell(
      selectedIndex: 2,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 22, 20, 28),
        children: [
          const Text(
            'Sua rotina',
            style: TextStyle(
              color: routineInk,
              fontSize: 28,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Planeje com flexibilidade, um dia de cada vez.',
            style: TextStyle(color: routineMuted, fontSize: 14),
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 18),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: routineBorder),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        '${_months[_visibleMonth.month - 1].toUpperCase()} ${_visibleMonth.year}',
                        style: const TextStyle(
                          color: routineInk,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.5,
                        ),
                      ),
                    ),
                    IconButton(
                      tooltip: 'Mês anterior',
                      onPressed: () => _changeMonth(-1),
                      icon: const Icon(Icons.chevron_left_rounded),
                    ),
                    IconButton(
                      tooltip: 'Próximo mês',
                      onPressed: () => _changeMonth(1),
                      icon: const Icon(Icons.chevron_right_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: 5),
                Row(
                  children: _weekdays
                      .map(
                        (day) => Expanded(
                          child: Center(
                            child: Text(
                              day,
                              style: const TextStyle(
                                color: routineMuted,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ),
                      )
                      .toList(),
                ),
                const SizedBox(height: 8),
                GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: cellCount,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 7,
                    mainAxisSpacing: 4,
                    crossAxisSpacing: 4,
                  ),
                  itemBuilder: (context, index) {
                    final day = index - offset + 1;
                    if (day < 1 || day > daysInMonth) {
                      return const SizedBox.shrink();
                    }
                    final date = DateTime(
                      _visibleMonth.year,
                      _visibleMonth.month,
                      day,
                    );
                    final isSelected = DateUtils.isSameDay(date, _selectedDate);
                    final hasTasks = RoutineStore.tasksFor(date).isNotEmpty;
                    return InkWell(
                      borderRadius: BorderRadius.circular(24),
                      onTap: () => setState(() => _selectedDate = date),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 34,
                            height: 34,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: isSelected ? routineBlue : null,
                              shape: BoxShape.circle,
                            ),
                            child: Text(
                              '$day',
                              style: TextStyle(
                                color: isSelected ? Colors.white : routineInk,
                                fontWeight: isSelected || hasTasks
                                    ? FontWeight.w800
                                    : FontWeight.w500,
                              ),
                            ),
                          ),
                          if (hasTasks)
                            Container(
                              width: 4,
                              height: 4,
                              decoration: const BoxDecoration(
                                color: routineBlue,
                                shape: BoxShape.circle,
                              ),
                            ),
                        ],
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            children: [
              Expanded(
                child: Text(
                  '${_selectedDate.day} de ${_months[_selectedDate.month - 1]}',
                  style: const TextStyle(
                    color: routineInk,
                    fontSize: 19,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              TextButton.icon(
                onPressed: _addTask,
                icon: const Icon(Icons.add_rounded),
                label: const Text('Adicionar'),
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
                'Nenhum compromisso para este dia. Que tal reservar um tempo para você?',
                style: TextStyle(color: routineMuted, height: 1.45),
              ),
            )
          else
            ...tasks.map(
              (task) => Card(
                elevation: 0,
                color: Colors.white,
                margin: const EdgeInsets.only(bottom: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                  side: const BorderSide(color: routineBorder),
                ),
                child: ListTile(
                  leading: const Icon(
                    Icons.event_available_rounded,
                    color: routineBlue,
                  ),
                  title: Text(
                    task.title,
                    style: const TextStyle(
                      color: routineInk,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  subtitle: Text(
                    '${RoutineStore.formatTime(task.time)}  ·  ${task.category}',
                    style: const TextStyle(color: routineMuted),
                  ),
                  trailing: Checkbox(
                    value: task.isDone,
                    activeColor: routineBlue,
                    onChanged: (value) =>
                        setState(() => task.isDone = value ?? false),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
