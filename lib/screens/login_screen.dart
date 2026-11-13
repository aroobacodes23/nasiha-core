import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import '../widgets/common.dart';
import 'main_shell.dart';
import 'signup_screen.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _hide = true;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _login() {
    if (!_form.currentState!.validate()) return;
    // TODO (Firebase week): FirebaseAuth.instance.signInWithEmailAndPassword(...)
    Navigator.pushAndRemoveUntil(context,
        MaterialPageRoute(builder: (_) => const MainShell()), (_) => false);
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
              const SizedBox(height: 16),
              const Icon(Icons.nightlight_round, size: 40, color: C.gold),
              const SizedBox(height: 16),
              Text('Welcome back', style: serif(32, weight: FontWeight.w600)),
              const SizedBox(height: 6),
              const Text('Sign in to continue your journey.',
                  style: TextStyle(color: C.muted)),
              const SizedBox(height: 32),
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
                validator: (v) =>
                    (v == null || v.isEmpty) ? 'Enter your password' : null,
                suffix: IconButton(
                  icon: Icon(_hide ? Icons.visibility_off : Icons.visibility,
                      color: C.muted),
                  onPressed: () => setState(() => _hide = !_hide),
                ),
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    // TODO: FirebaseAuth.instance.sendPasswordResetEmail(...)
                  },
                  child: const Text('Forgot password?',
                      style: TextStyle(color: C.gold)),
                ),
              ),
              const SizedBox(height: 8),
              GoldButton(label: 'Sign in', onPressed: _login),
              const SizedBox(height: 20),
              Row(children: const [
                Expanded(child: Divider()),
                Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Text('or', style: TextStyle(color: C.muted))),
                Expanded(child: Divider()),
              ]),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(
                    foregroundColor: C.brown,
                    side: const BorderSide(color: C.gold),
                    shape: const StadiumBorder(),
                  ),
                  // TODO: Google sign-in with firebase_auth + google_sign_in
                  onPressed: () {},
                  icon: const Icon(Icons.g_mobiledata, size: 32),
                  label: const Text('Continue with Google'),
                ),
              ),
              const SizedBox(height: 28),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('New here? ', style: TextStyle(color: C.muted)),
                  GestureDetector(
                    onTap: () => Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const SignupScreen())),
                    child: const Text('Create an account',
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
