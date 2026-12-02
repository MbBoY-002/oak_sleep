import 'package:material_ui/material_ui.dart';
import '../app_theme.dart';
import '../widgets/common.dart';
import '../widgets/auth_field.dart';
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: page([
    const OakLogo(), const SizedBox(height: 24), heading('Welcome back', size: 26), note('Sign in to your Oak Sleep account', size: 14), const SizedBox(height: 32),
    const AuthField('Email', 'sam@example.com', Icons.mail_outline), const AuthField('Password', '••••••••', Icons.lock_outline, password: true),
    Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => demoMessage(context, 'Password reset is not connected yet.'), child: const Text('Forgot Password?', style: TextStyle(color: blue)))),
    OakButton('Sign In', onTap: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false)), gap,
    Row(children: [const Expanded(child: Divider()), Padding(padding: const EdgeInsets.all(10), child: note('or')), const Expanded(child: Divider())]),
    OakButton('Continue with Google', outline: true, icon: Icons.g_mobiledata, onTap: () => demoMessage(context, 'Google sign-in is not connected yet.')),
    const SizedBox(height: 24), Row(mainAxisAlignment: MainAxisAlignment.center, children: [note("Don't have an account?"), TextButton(onPressed: () => Navigator.pushNamed(context, '/signup'), child: const Text('Sign Up', style: TextStyle(fontWeight: FontWeight.bold)))])
  ], padding: 24)));
}
