import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'login_screen.dart';
import 'main_shell.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});
  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _password = TextEditingController();
  final _confirm = TextEditingController();
  bool _hide = true;
  String? _gender; // 'male' or 'female' (saved to Firestore users document)

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _password.dispose();
    _confirm.dispose();
    super.dispose();
  }

  void _signup() {
    final ok = _form.currentState!.validate();
    if (_gender == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('Please select your gender')));
      return;
    }
    if (!ok) return;
    // TODO (Firebase week): createUserWithEmailAndPassword(...) and then
    // write users/{uid}: name, email, gender, onboarding_complete
    Navigator.pushAndRemoveUntil(context,
        MaterialPageRoute(builder: (_) => const MainShell()), (_) => false);
  }

  Widget _genderChip(String value, String label, IconData icon) {
    final selected = _gender == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _gender = value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: selected ? C.night : C.card,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, color: selected ? Colors.white : C.muted),
              const SizedBox(width: 8),
              Text(label,
                  style: TextStyle(
                      fontWeight: FontWeight.w600,
                      color: selected ? Colors.white : C.brown)),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return NasihaPage(
      actions: const [],
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Form(
          key: _form,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 8),
              Text('Create your account',
                  style: serif(30, weight: FontWeight.w600)),
              const SizedBox(height: 6),
              const Text('Begin your journey with Nasiha.',
                  style: TextStyle(color: C.muted)),
              const SizedBox(height: 26),
              NasihaField(
                  controller: _name,
                  hint: 'Full name',
                  icon: Icons.person_outline,
                  validator: requiredField),
              const SizedBox(height: 14),
              NasihaField(
                  controller: _email,
                  hint: 'Email',
                  icon: Icons.mail_outline,
                  keyboardType: TextInputType.emailAddress,
                  validator: emailValidator),
              const SizedBox(height: 14),
              NasihaField(
                controller: _password,
                hint: 'Password',
                icon: Icons.lock_outline,
                obscure: _hide,
                validator: passwordValidator,
                suffix: IconButton(
                  icon: Icon(_hide ? Icons.visibility_off : Icons.visibility,
                      color: C.muted),
                  onPressed: () => setState(() => _hide = !_hide),
                ),
              ),
              const SizedBox(height: 14),
              NasihaField(
                controller: _confirm,
                hint: 'Confirm password',
                icon: Icons.lock_outline,
                obscure: _hide,
                validator: (v) =>
                    v != _password.text ? 'Passwords do not match' : null,
              ),
              const SizedBox(height: 22),
              const Text('I am',
                  style: TextStyle(fontWeight: FontWeight.w600, fontSize: 15)),
              const SizedBox(height: 10),
              Row(children: [
                _genderChip('male', 'Male', Icons.male),
                const SizedBox(width: 12),
                _genderChip('female', 'Female', Icons.female),
              ]),
              const SizedBox(height: 28),
              GoldButton(label: 'Create account', onPressed: _signup),
              const SizedBox(height: 22),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account? ',
                      style: TextStyle(color: C.muted)),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (_) => const LoginScreen())),
                    child: const Text('Sign in',
                        style: TextStyle(
                            color: C.gold,
                            fontWeight: FontWeight.w600,
                            decoration: TextDecoration.underline)),
                  ),
                ],
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
