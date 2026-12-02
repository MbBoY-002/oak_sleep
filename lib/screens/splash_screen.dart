import 'dart:async';
import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import '../widgets/common.dart';
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});
  @override
  State<SplashScreen> createState() => _SplashScreenState();
}
class _SplashScreenState extends State<SplashScreen> {
  Timer? timer;
  int dot = 0;
  @override
  void initState() {
    super.initState();
    timer = Timer.periodic(const Duration(milliseconds: 500), (t) {
      if (t.tick >= 6) { t.cancel(); Navigator.pushReplacementNamed(context, '/login'); }
      else { setState(() { dot = t.tick % 3; }); }
    });
  }
  @override
  void dispose() { timer?.cancel(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(body: Container(
    width: double.infinity, decoration: const BoxDecoration(gradient: LinearGradient(colors: [paleBlue, bg, Color(0xFFE0F2FE)], begin: Alignment.topLeft, end: Alignment.bottomRight)),
    child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
      Container(width: 88, height: 88, decoration: BoxDecoration(gradient: gradient, borderRadius: BorderRadius.circular(26), boxShadow: const [BoxShadow(color: Color(0x401B3A6B), blurRadius: 30, offset: Offset(0,12))]), child: const Icon(Icons.dark_mode_outlined, color: Colors.white, size: 44)),
      const SizedBox(height: 20), heading('Oak Sleep', size: 32, color: navy), note('Smart sleep, smarter nights', size: 14), const SizedBox(height: 48),
      Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(3, (i) => Container(margin: const EdgeInsets.all(4), width: 8, height: 8, decoration: BoxDecoration(color: dot == i ? navy : border, shape: BoxShape.circle)))),
    ])));
}
