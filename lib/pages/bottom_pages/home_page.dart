import 'package:fithub/widgets/my_button_widget.dart';
import 'package:fithub/widgets/stat_card_widget.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: const DecorationImage(
                image: AssetImage('assets/images/background_pic.png'),
                fit: BoxFit.cover,
                // Darken the photo so the text is readable
                colorFilter: ColorFilter.mode(Colors.black54, BlendMode.darken),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  "TODAY'S WORKOUT",
                  style: TextStyle(fontSize: 11, color: Color(0xFFFB923C)),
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

          // Weight and BMI
          const Row(
            children: [
              Expanded(
                child: StatCardWidget(
                  label: "Weight",
                  value: "72 kg",
                  note: "Goal: 70 kg",
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StatCardWidget(
                  label: "BMI",
                  value: "23.1",
                  note: "Healthy range",
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          // Steps and workouts
          const Row(
            children: [
              Expanded(
                child: StatCardWidget(
                  label: "Steps today",
                  value: "6,420",
                  note: "Goal: 8,000",
                ),
              ),
              SizedBox(width: 12),
              Expanded(
                child: StatCardWidget(
                  label: "Workouts",
                  value: "3 of 4",
                  progress: 0.75,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // Weekly review
          const Card(
            color: Colors.white,
            margin: EdgeInsets.zero,
            child: Padding(
              padding: EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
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
