import 'package:fithub/pages/bottom_pages/home_page.dart';
import 'package:fithub/pages/bottom_pages/plans_page.dart';
import 'package:fithub/pages/bottom_pages/profile_page.dart';
import 'package:fithub/pages/bottom_pages/progress_page.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const new({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  // Home is open by default
  int _selectedIndex = 0;

  final List<Widget> _lstBottomScreen = const [
    HomePage(),
    PlansPage(),
    ProgressPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(child: _lstBottomScreen[_selectedIndex]),
      bottomNavigationBar: Container(
        // Thin line above the navigation bar
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: Color(0xFFE7E5E4))),
        ),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_outlined),
              label: "Plans",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.bar_chart),
              label: "Progress",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              label: "Profile",
            ),
          ],
          backgroundColor: Colors.white,
          elevation: 0,
          selectedItemColor: const Color(0xFFF97316),
          unselectedItemColor: const Color(0xFF78716C),
          selectedFontSize: 10,
          unselectedFontSize: 10,
          selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
          currentIndex: _selectedIndex,
          onTap: (index) {
            setState(() {
              _selectedIndex = index;
            });
          },
        ),
      ),
    );
  }
}
