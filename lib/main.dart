import 'package:material_ui/material_ui.dart';
import 'app_theme.dart';
import 'screens/splash_screen.dart';
import 'screens/login_screen.dart';
import 'screens/signup_screen.dart';
import 'screens/main_screen.dart';
import 'screens/temperature_screen.dart';
import 'screens/add_device_screen.dart';

void main() => runApp(const OakSleepApp());
class OakSleepApp extends StatelessWidget {
  const OakSleepApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Oak Sleep', debugShowCheckedModeBanner: false, theme: appTheme,
    initialRoute: '/', routes: {
      '/': (_) => const SplashScreen(), '/login': (_) => const LoginScreen(),
      '/signup': (_) => const SignupScreen(), '/home': (_) => const MainScreen(),
      '/temperature': (_) => const TemperatureScreen(), '/add-device': (_) => const AddDeviceScreen(),
    },
  );
}
