import 'package:flutter/material.dart';

import '../models/task.dart';

class TaskTile extends StatelessWidget {
  const TaskTile({super.key, required this.task, required this.onToggle});

  final Task task;
  final ValueChanged<Task> onToggle;

  String _labelPrioritas(int prioritas) {
    switch (prioritas) {
      case 1:
        return 'Tinggi';
      case 2:
        return 'Sedang';
      default:
        return 'Rendah';
    }
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme warna = Theme.of(context).colorScheme;
    final DateTime? tanggal = Task.bacaTanggal(task);

    return Card(
      child: CheckboxListTile(
        value: task.done,
        onChanged: (_) => onToggle(task),
        controlAffinity: ListTileControlAffinity.leading,
        title: Text(
          task.title,
          style: TextStyle(
            decoration: task.done ? TextDecoration.lineThrough : null,
          ),
        ),
        // Wrap, bukan Row: baris info turun ke baris baru di layar sempit
        // sehingga tidak overflow.
        subtitle: Wrap(
          spacing: 12,
          runSpacing: 4,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: <Widget>[
            _Info(
              icon: Icons.flag,
              teks: _labelPrioritas(task.prioritas),
              warna: warna.primary,
            ),
            _Info(
              icon: Icons.book,
              teks: task.course,
              warna: warna.secondary,
            ),
            if (tanggal != null)
              _Info(
                icon: Icons.calendar_today,
                teks: '${tanggal.day}/${tanggal.month}/${tanggal.year}',
                warna: warna.secondary,
              ),
          ],
        ),
      ),
    );
  }
}

class _Info extends StatelessWidget {
  const _Info({required this.icon, required this.teks, required this.warna});

  final IconData icon;
  final String teks;
  final Color warna;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Icon(icon, size: 14, color: warna),
        const SizedBox(width: 4),
        Flexible(child: Text(teks)),
      ],
    );
  }
}