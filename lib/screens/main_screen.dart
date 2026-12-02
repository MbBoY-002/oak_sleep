import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import 'home_screen.dart';
import 'auto_sleep_screen.dart';
import 'reports_screen.dart';
import 'devices_screen.dart';
import 'settings_screen.dart';
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  int selected = 0;
  void changeTab(int index) => setState(() { selected = index; });
  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(child: IndexedStack(index: selected, children: [HomeScreen(onTab: changeTab), AutoSleepScreen(onBack: () => changeTab(0)), const ReportsScreen(), const DevicesScreen(), const SettingsScreen()])),
    bottomNavigationBar: BottomNavigationBar(type: BottomNavigationBarType.fixed, backgroundColor: Colors.white, elevation: 1, selectedItemColor: navy, unselectedItemColor: const Color(0xFFCBD5E1), selectedFontSize: 10, unselectedFontSize: 10, currentIndex: selected, onTap: changeTab, items: const [
      BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Home'), BottomNavigationBarItem(icon: Icon(Icons.dark_mode_outlined), label: 'Auto Sleep'), BottomNavigationBarItem(icon: Icon(Icons.bar_chart), label: 'Reports'), BottomNavigationBarItem(icon: Icon(Icons.phone_android), label: 'Devices'), BottomNavigationBarItem(icon: Icon(Icons.settings_outlined), label: 'Settings'),
    ]),
  );
}
