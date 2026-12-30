import 'package:material_ui/material_ui.dart';

class StatCardWidget extends StatelessWidget {
  const new({
    super.key,
    required this.label,
    required this.value,
    this.note = "",
    this.progress,
  });

  final String label;
  final String value;
  final String note;
  final double? progress;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: const TextStyle(fontSize: 12)),
            const SizedBox(height: 8),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            // Show the bar if there is progress, otherwise show the note
            if (progress != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 4),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 6,
                  borderRadius: BorderRadius.circular(3),
                  color: const Color(0xFFF97316),
                  backgroundColor: const Color(0xFFFED7AA),
                ),
              )
            else
              Text(note, style: const TextStyle(fontSize: 10)),
          ],
        ),
      ),
    );
  }
}
