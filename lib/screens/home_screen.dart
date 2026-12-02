import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import '../widgets/common.dart';
class HomeScreen extends StatelessWidget {
  final ValueChanged<int> onTab;
  const HomeScreen({super.key, required this.onTab});
  Widget action(String title, IconData icon, Color color, Color fill, VoidCallback tap) => InkWell(onTap: tap, child: OakCard(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [iconBox(icon, color, fill: fill), gap, heading(title, size: 13.5), gap, const Icon(Icons.chevron_right, color: subtle, size: 15)])));
  @override
  Widget build(BuildContext context) => Column(children: [
    Container(color: Colors.white, padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14), child: Row(children: [Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const OakLogo(), note('Hi Sam 👋')]), const Spacer(), Flexible(child: Container(padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5), decoration: BoxDecoration(color: bg, border: Border.all(color: border), borderRadius: BorderRadius.circular(20)), child: Row(mainAxisSize: MainAxisSize.min, children: [const Icon(Icons.circle, color: green, size: 7), const SizedBox(width: 5), Flexible(child: note('Master Bedroom', color: ink, size: 11.5)), const Icon(Icons.expand_more, color: subtle, size: 13)]))), space, GestureDetector(onTap: () => onTab(4), child: const CircleAvatar(radius: 17, backgroundColor: navy, child: Icon(Icons.person_outline, size: 16, color: Colors.white)))])),
    Expanded(child: page([
      Row(children: [stat('68°F','Room Temp',navy), space, stat('42%','Humidity',purple), space, stat('89','Sleep Score',green)]), gap,
      OakCard(dark: true, child: Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [note('Current Sleep Status', color: Colors.white70), heading('Active · 72°F', size: 18, color: Colors.white), note('Auto sleep engaged · 6h remaining', color: Colors.white70)])), const CircleAvatar(backgroundColor: Color(0x30FFFFFF), child: Icon(Icons.dark_mode_outlined, color: Colors.white))])), gap,
      OakCard(child: Row(children: [iconBox(Icons.phone_android, sky, fill: const Color(0xFFF0F9FF),size: 36), space, Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [heading('Oak Sleep Pad',size: 13),note('● Connected · FW 3.2.1',color: green)])), note('Online', color: green)])), gap,
      label('Quick Actions'), Row(children: [Expanded(child: action('Temperature\nControl',Icons.thermostat,navy,paleBlue,() => Navigator.pushNamed(context,'/temperature'))),space,Expanded(child: action('Auto Sleep',Icons.dark_mode_outlined,purple,const Color(0xFFF5F3FF),() => onTab(1)))]), gap,
      Row(children: [Expanded(child: action('Reports',Icons.bar_chart,green,const Color(0xFFF0FDF4),() => onTab(2))),space,Expanded(child: action('Devices',Icons.phone_android,amber,const Color(0xFFFFFBEB),() => onTab(3)))]),
    ])),
  ]);
}
