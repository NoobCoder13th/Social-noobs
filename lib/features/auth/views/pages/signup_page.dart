import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:social_noobs/core/utils/custom_loader.dart';
import 'package:social_noobs/features/auth/controllers/auth_controller.dart';
import 'package:social_noobs/features/auth/utils/form_validator.dart';
import 'package:social_noobs/features/auth/views/pages/login_page.dart';
import 'package:social_noobs/features/auth/views/widgets/auth_btn.dart';
import 'package:social_noobs/features/auth/views/widgets/auth_text_field.dart';
import 'package:social_noobs/themes/theme.dart';

class SignupPage extends ConsumerStatefulWidget {
  const SignupPage({super.key});

  @override
  ConsumerState<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends ConsumerState<SignupPage> {
  final TextEditingController _userName = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  final _formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    _userName.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _validateForm() async {
    if (_formKey.currentState!.validate()) {
      await ref
          .read(authControllerProvider.notifier)
          .signup(
            name: _userName.text.trim(),
            email: _emailController.text.trim(),
            password: _passwordController.text.trim(),
            con: context,
          );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ref.watch(authControllerProvider)
          ? CustomLoader()
          : SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: SizedBox(
                width: double.infinity,
                height: MediaQuery.sizeOf(context).height,
                child: Form(
                  key: _formKey,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        'Become A Member on Social Noobs',
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 32),

                      AuthTextField(
                        title: 'User Name',
                        hintText: 'Enter a User Name',
                        controller: _userName,
                        leadingIcon: Icons.person_outline,
                        formValidator: AuthFormValidator.username,
                      ),

                      const SizedBox(height: 23),

                      AuthTextField(
                        title: 'Email',
                        hintText: 'Enter your email',
                        controller: _emailController,
                        leadingIcon: Icons.email_outlined,
                        formValidator: AuthFormValidator.email,
                      ),

                      const SizedBox(height: 23),

                      AuthTextField(
                        title: 'Password',
                        hintText: 'Enter your password',
                        controller: _passwordController,
                        obscureText: true,
                        leadingIcon: Icons.lock_outline,
                        formValidator: AuthFormValidator.password,
                      ),

                      const SizedBox(height: 23),

                      AuthTextField(
                        title: 'Confirm Password',
                        hintText: 'Confirm your password',
                        controller: _confirmPasswordController,
                        obscureText: true,
                        leadingIcon: Icons.lock_outline,
                        formValidator: (value) {
                          return AuthFormValidator.confirmPassword(
                            value,
                            _passwordController.text,
                          );
                        },
                      ),

                      const SizedBox(height: 27),

                      AuthButton(text: 'Sign Up', onTap: _validateForm),

                      const SizedBox(height: 18),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Already have an account? ",
                            style: TextStyle(color: context.textMuted),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => LoginPage(),
                                ),
                              );
                            },
                            child: Text(
                              'Log in',
                              style: TextStyle(color: context.textColor),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ),
    );
  }
}
