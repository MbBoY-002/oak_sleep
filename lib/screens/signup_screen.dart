import 'package:material_ui/material_ui.dart';
import '../widgets/common.dart';
import '../widgets/auth_field.dart';
class SignupScreen extends StatelessWidget {
  const SignupScreen({super.key});
  @override
  Widget build(BuildContext context) => Scaffold(body: SafeArea(child: page([
    const OakLogo(), const SizedBox(height: 20), heading('Create Account', size: 26), note('Start your smarter sleep journey', size: 13), const SizedBox(height: 24),
    const AuthField('Full Name', 'Sam Wilson', Icons.person_outline), const AuthField('Email', 'sam@example.com', Icons.mail_outline), const AuthField('Password', '••••••••', Icons.lock_outline, password: true), const AuthField('Confirm Password', '••••••••', Icons.lock_outline, password: true),
    gap, OakButton('Create Account', onTap: () => Navigator.pushNamedAndRemoveUntil(context, '/home', (_) => false)), gap,
    Row(mainAxisAlignment: MainAxisAlignment.center, children: [note('Already have an account?'), TextButton(onPressed: () => Navigator.pop(context), child: const Text('Sign In'))])
  ], padding: 24)));
}
