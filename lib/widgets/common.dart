import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';

// Shared widgets keep each screen short and easy to read.
Widget label(String value) => Padding(padding: const EdgeInsets.only(top: 5, bottom: 7), child: Text(value.toUpperCase(), style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w600, letterSpacing: 1, color: subtle)));
Widget heading(String value, {double size = 20, Color color = ink}) => Text(value, style: TextStyle(fontSize: size, color: color, fontWeight: FontWeight.w800));
Widget note(String value, {Color color = subtle, double size = 12}) => Text(value, style: TextStyle(color: color, fontSize: size));
const gap = SizedBox(height: 11);
const space = SizedBox(width: 8);

class OakCard extends StatelessWidget {
  final Widget child;
  final bool dark;
  final EdgeInsets padding;
  const OakCard({super.key, required this.child, this.dark = false, this.padding = const EdgeInsets.all(16)});
  @override
  Widget build(BuildContext context) => Container(
    padding: padding,
    decoration: BoxDecoration(color: Colors.white, gradient: dark ? gradient : null,
      borderRadius: BorderRadius.circular(16), border: Border.all(color: const Color(0xFFF1F5F9)),
      boxShadow: const [BoxShadow(color: Color(0x101B3A6B), blurRadius: 12, offset: Offset(0,2))]), child: child);
}
class OakLogo extends StatelessWidget {
  const OakLogo({super.key});
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Container(width: 22, height: 22, decoration: BoxDecoration(gradient: gradient, borderRadius: BorderRadius.circular(7)), child: const Icon(Icons.dark_mode_outlined, color: Colors.white, size: 15)),
    const SizedBox(width: 6), heading('Oak Sleep', size: 15, color: navy),
  ]);
}
class OakButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  final bool outline;
  final IconData? icon;
  const OakButton(this.text, {super.key, required this.onTap, this.outline = false, this.icon});
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(gradient: outline ? null : gradient, color: outline ? Colors.white : null, borderRadius: BorderRadius.circular(14), border: outline ? Border.all(color: border) : null),
    child: TextButton(onPressed: onTap, style: TextButton.styleFrom(minimumSize: const Size(double.infinity, 49), foregroundColor: outline ? ink : Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: Row(mainAxisSize: MainAxisSize.min, children: [if(icon != null) ...[Icon(icon, size: 18), space], Text(text, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14))])));
}
Widget iconBox(IconData icon, Color color, {Color fill = paleBlue, double size = 40}) => Container(width: size, height: size, decoration: BoxDecoration(color: fill, borderRadius: BorderRadius.circular(11)), child: Icon(icon, color: color, size: 20));
Widget stat(String value, String title, Color color) => Expanded(child: OakCard(padding: const EdgeInsets.all(12), child: Column(children: [heading(value, size: 22, color: color), note(title, size: 10.5)])));
Widget chip(String title, bool selected, VoidCallback tap) => InkWell(onTap: tap, borderRadius: BorderRadius.circular(8), child: Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7), decoration: BoxDecoration(color: selected ? navy : const Color(0xFFF1F5F9), borderRadius: BorderRadius.circular(8)), child: Text(title, style: TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: selected ? Colors.white : muted))));
Widget page(List<Widget> children, {double padding = 16}) => ListView(padding: EdgeInsets.all(padding), children: children);
void demoMessage(BuildContext context, String message) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
