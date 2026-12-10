
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Dashboard page")),
      body: SafeArea(
        child: Container(
          alignment: .center,
          child: const Text("Fithub Dashboard"),
        ),
      ),
    );
  }
}
