import 'package:fithub/models/stat_model.dart';
import 'package:fithub/widgets/my_button_widget.dart';
import 'package:fithub/widgets/stat_card_widget.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    // Dummy data
    const List<StatModel> stats = [
      StatModel(label: "Weight", value: "72", unit: "kg", note: "Goal: 70 kg"),
      StatModel(label: "BMI", value: "23.1", note: "Healthy range"),
      StatModel(label: "Steps today", value: "6,420", note: "Goal: 8,000"),
      StatModel(label: "Workouts", value: "3 of 4", progress: 0.75),
    ];

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          // Greeting
          const Row(
            children: [
              CircleAvatar(
                backgroundColor: Color(0xFFFFEDD5),
                child: Text(
                  "B",
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFF97316),
                  ),
                ),
              ),
              SizedBox(width: 12),
              Text(
                "Hello, Bikesh",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // Today's workout
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: const DecorationImage(
                image: AssetImage('assets/images/background_pic.png'),
                fit: BoxFit.cover,
                // Darken the image so the text is readable
                colorFilter: ColorFilter.mode(
                  Color(0xB3000000),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Column(
              crossAxisAlignment: .start,
              children: [
                const Text(
                  "TODAY'S WORKOUT",
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFB923C),
                  ),
                ),
                const SizedBox(height: 6),
                const Text(
                  "Push Day",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const Text(
                  "4 exercises",
                  style: TextStyle(fontSize: 12, color: Colors.white70),
                ),
                const SizedBox(height: 20),
                MyButtonWidget(
                  text: "Start workout",
                  icon: Icons.play_arrow_rounded,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Stat cards
          GridView.count(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 1.5,
            // The page scrolls, not the grid
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            children: [for (final stat in stats) StatCardWidget(stat: stat)],
          ),
          const SizedBox(height: 24),

          // Weekly review
          Card(
            color: Colors.white,
            margin: EdgeInsets.zero,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Padding(
              padding: EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    "WEEKLY REVIEW",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 4),
                  Text(
                    "3 of 4 workouts done and bench press up 2.5 kg. "
                    "Aim for one more session next week.",
                    style: TextStyle(fontSize: 11, color: Color(0xFF78716C)),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
