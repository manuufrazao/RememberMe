import 'package:flutter/material.dart';
import 'package:rememberme/routine_data.dart';
import 'package:rememberme/routine_shell.dart';

Future<bool> showAddTaskDialog(
  BuildContext context, {
  required DateTime initialDate,
}) async {
  var title = '';
  var selectedDate = DateUtils.dateOnly(initialDate);
  var selectedTime = TimeOfDay.now();
  var category = 'Pessoal';

  final created = await showDialog<bool>(
    context: context,
    builder: (dialogContext) => StatefulBuilder(
      builder: (context, setDialogState) => AlertDialog(
        backgroundColor: Colors.white,
        title: const Text(
          'Novo compromisso',
          style: TextStyle(color: routineInk, fontWeight: FontWeight.w700),
        ),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              TextField(
                autofocus: true,
                textCapitalization: TextCapitalization.sentences,
                onChanged: (value) => title = value,
                decoration: const InputDecoration(
                  labelText: 'O que você quer fazer?',
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 14),
              DropdownButtonFormField<String>(
                initialValue: category,
                decoration: const InputDecoration(
                  labelText: 'Categoria',
                  border: OutlineInputBorder(),
                ),
                items: const ['Trabalho', 'Bem-estar', 'Pessoal']
                    .map(
                      (item) =>
                          DropdownMenuItem(value: item, child: Text(item)),
                    )
                    .toList(),
                onChanged: (value) {
                  if (value != null) setDialogState(() => category = value);
                },
              ),
              const SizedBox(height: 8),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.calendar_today_rounded),
                title: Text(
                  '${selectedDate.day}/${selectedDate.month}/${selectedDate.year}',
                ),
                subtitle: const Text('Data'),
                onTap: () async {
                  final date = await showDatePicker(
                    context: context,
                    initialDate: selectedDate,
                    firstDate: DateTime.now().subtract(
                      const Duration(days: 365),
                    ),
                    lastDate: DateTime.now().add(const Duration(days: 730)),
                  );
                  if (date != null) {
                    setDialogState(
                      () => selectedDate = DateUtils.dateOnly(date),
                    );
                  }
                },
              ),
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.schedule_rounded),
                title: Text(selectedTime.format(context)),
                subtitle: const Text('Horário'),
                onTap: () async {
                  final time = await showTimePicker(
                    context: context,
                    initialTime: selectedTime,
                  );
                  if (time != null) setDialogState(() => selectedTime = time);
                },
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Cancelar'),
          ),
          FilledButton(
            onPressed: () {
              final trimmedTitle = title.trim();
              if (trimmedTitle.isEmpty) return;
              RoutineStore.tasks.add(
                RoutineTask(
                  title: trimmedTitle,
                  time: selectedTime,
                  category: category,
                  date: selectedDate,
                ),
              );
              Navigator.pop(dialogContext, true);
            },
            child: const Text('Salvar'),
          ),
        ],
      ),
    ),
  );
  return created ?? false;
}
