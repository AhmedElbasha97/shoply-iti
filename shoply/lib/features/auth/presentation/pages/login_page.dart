// lib/features/auth/presentation/pages/login_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../home/presentation/pages/product_page_warpper.dart';
import '../cubit/auth_cubit.dart';
import '../cubit/auth_state.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController emailCtrl = TextEditingController();
  final TextEditingController passCtrl = TextEditingController();
  bool isRegister = false;

  @override
  void dispose() {
    emailCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthError) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(state.message)));
        }
        if (state is AuthAuthenticated) {
          ScaffoldMessenger.of(context)
              .showSnackBar(const SnackBar(content: Text('Welcome!')));
          Navigator.pop(context, true);
        }
      },
      builder: (context, state) {
        final cubit = context.read<AuthCubit>();
        String? emailError;
        String? passwordError;

        if (state is AuthValidationError) {
          emailError = state.errors['email'];
          passwordError = state.errors['password'];
        }

        return Scaffold(
          appBar: AppBar(title: Text(isRegister ? 'Register' : 'Login')),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: emailCtrl,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    errorText: emailError,
                  ),
                ),
                const SizedBox(height: 12),
                TextFormField(
                  controller: passCtrl,
                  obscureText: false,
                  validator: (value) {
                    return value!.length < 6
                        ? 'Password must be at least 6 characters'
                        : "";
                  },
                  decoration: InputDecoration(
                    labelText: 'Password',
                    errorText: passwordError,
                  ),
                ),
                const SizedBox(height: 24),
                if (state is AuthLoading)
                  const CircularProgressIndicator()
                else
                  ElevatedButton(
                    onPressed: () {
                      final email = emailCtrl.text.trim();
                      final password = passCtrl.text;
                      if (isRegister) {
                        cubit.register(email, password,context);

                      } else {
                        cubit.signIn(email, password,context);

                      }

                    },
                    child: Text(isRegister ? 'Register' : 'Login'),
                  ),
                TextButton(
                  onPressed: () => setState(() => isRegister = !isRegister),
                  child: Text(
                    isRegister
                        ? 'Already have an account? Login'
                        : 'Don’t have an account? Register',
                  ),
                ),
                TextButton(
                  onPressed: () =>
                      cubit.sendPasswordReset(emailCtrl.text.trim()),
                  child: const Text('Forgot password?'),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
