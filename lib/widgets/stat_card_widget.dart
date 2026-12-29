import 'package:fithub/models/stat_model.dart';
import 'package:material_ui/material_ui.dart';

class StatCardWidget extends StatelessWidget {
  const new({super.key, required this.stat});

  final StatModel stat;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: .start,
          mainAxisAlignment: .spaceBetween,
          children: [
            Text(
              stat.label,
              style: const TextStyle(fontSize: 12, color: Color(0xFF78716C)),
            ),
            Text(
              // Unit is only shown when there is one
              stat.unit == null ? stat.value : "${stat.value} ${stat.unit}",
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            if (stat.note != null)
              Text(
                stat.note!,
                style: const TextStyle(fontSize: 10, color: Color(0xFF78716C)),
              ),
            if (stat.progress != null)
              LinearProgressIndicator(
                value: stat.progress,
                minHeight: 6,
                borderRadius: BorderRadius.circular(3),
                color: const Color(0xFFF97316),
                backgroundColor: const Color(0xFFFED7AA),
              ),
          ],
        ),
      ),
    );
  }
}
