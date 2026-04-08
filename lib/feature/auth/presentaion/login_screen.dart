import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:new_app/core/error/failures.dart';
import 'package:new_app/feature/auth/provider/auth_provider.dart';
import 'package:new_app/utils/validators/validation.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final formkey = GlobalKey<FormState>();

  Map<String, List<String>> _serverErrors = {};

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  void _clearServerErrorsForField(String field) {
    if (_serverErrors.containsKey(field)) {
      setState(() {
        _serverErrors.remove(field);
      });
    }
  }

  void _clearAllServerErrors() {
    setState(() => _serverErrors = {});
  }

  Future<void> _login() async {
    final email = emailController.text.trim();
    final password = passwordController.text.trim();
    if (formkey.currentState?.validate() == false) {
      return;
    }

    ref.read(authProvider.notifier).login(email: email, password: password);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    ref.listen(authProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            context.go('/home');
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Login successful."),
                backgroundColor: Colors.green,
              ),
            );
          }
        },
        error: (err, stack) {
          if (err is ValidationFailure && err.fieldErrors != null) {
            setState(() {
              _serverErrors = err.fieldErrors!;
            });
          } else if (err is Failure) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(err.message), backgroundColor: Colors.red),
            );
          } else {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("An unexpected error occurred"),
                backgroundColor: Colors.red,
              ),
            );
          }
        },
      );
    });

    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: formkey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 16),
              TextFormField(
                // validator: (value) =>
                //     TValidator.validateEmptyText('Email', value),
                controller: emailController,
                decoration: InputDecoration(
                  labelText: 'Email',
                  errorText: _serverErrors['email']?.join('\n'),
                ),
                onChanged: (_) => _clearServerErrorsForField('email'),
              ),
              const SizedBox(height: 16),
              TextFormField(
                validator: (value) =>
                    TValidator.validateEmptyText('Password', value),
                controller: passwordController,
                obscureText: true,
                decoration: InputDecoration(
                  labelText: 'Password',
                  errorText: _serverErrors['password']?.join('\n'),
                ),
                onChanged: (_) => _clearServerErrorsForField('password'),
              ),
              const SizedBox(height: 16),

              const SizedBox(height: 16),

              authState.isLoading
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: _login,
                      child: const Text('Login'),
                    ),

              TextButton(
                onPressed: () => context.go('/register'),
                child: const Text("Don't have an account? Register"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
