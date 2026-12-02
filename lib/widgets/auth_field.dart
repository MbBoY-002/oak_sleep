import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
class AuthField extends StatefulWidget {
  final String title, hint;
  final IconData icon;
  final bool password;
  const AuthField(this.title, this.hint, this.icon, {super.key, this.password = false});
  @override
  State<AuthField> createState() => _AuthFieldState();
}
class _AuthFieldState extends State<AuthField> {
  bool hidden = true;
  @override
  Widget build(BuildContext context) => Padding(padding: const EdgeInsets.only(bottom: 12), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
    Text(widget.title, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: muted)), const SizedBox(height: 6),
    TextField(obscureText: widget.password && hidden, keyboardType: widget.title == 'Email' ? TextInputType.emailAddress : TextInputType.text,
      decoration: InputDecoration(hintText: widget.hint, hintStyle: const TextStyle(fontSize: 14, color: subtle), prefixIcon: Icon(widget.icon, size: 17, color: subtle), suffixIcon: widget.password ? IconButton(icon: Icon(hidden ? Icons.visibility_outlined : Icons.visibility_off_outlined, size: 17, color: subtle), onPressed: () => setState(() { hidden = !hidden; })) : null)),
  ]));
}
