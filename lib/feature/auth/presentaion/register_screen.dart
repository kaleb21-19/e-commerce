import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:new_app/app/router/route_path.dart';
import 'package:new_app/core/error/failures.dart';
import 'package:new_app/feature/auth/model/user_model.dart';
import 'package:new_app/feature/auth/provider/auth_provider.dart';
import 'package:new_app/utils/validators/validation.dart';

class RegisterScreen extends ConsumerStatefulWidget {
  const RegisterScreen({super.key});

  @override
  ConsumerState<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends ConsumerState<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();

  // Local state for server validation errors
  Map<String, List<String>> _serverErrors = {};

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _passwordController.dispose();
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

  Future<void> _register() async {
    _clearAllServerErrors(); // Clear old server errors before new attempt

    if (_formKey.currentState?.validate() != true) {
      return;
    }

    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final phone = _phoneController.text.trim();
    final password = _passwordController.text.trim();

    await ref
        .read(authProvider.notifier)
        .register(name: name, email: email, phone: phone, password: password);
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);

    // Listen for state changes (success, errors)
    ref.listen<AsyncValue<UserModel?>>(authProvider, (previous, next) {
      next.whenOrNull(
        data: (user) {
          if (user != null) {
            // Success → go to login (or home, depending on your flow)
            context.go(RoutePath.login);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text("Registration successful! Please login."),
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
      appBar: AppBar(title: const Text("Register")),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  decoration: InputDecoration(
                    labelText: 'Full Name',
                    border: const OutlineInputBorder(),
                    errorText: _serverErrors['name']?.join('\n'),
                    errorMaxLines: 3,
                  ),
                  textCapitalization: TextCapitalization.words,
                  validator: (v) => TValidator.validateEmptyText('Name', v),
                  onChanged: (_) => _clearServerErrorsForField('name'),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _emailController,
                  decoration: InputDecoration(
                    labelText: 'Email',
                    border: const OutlineInputBorder(),
                    errorText: _serverErrors['email']?.join('\n'),
                    errorMaxLines: 3,
                  ),
                  keyboardType: TextInputType.emailAddress,
                  //validator: TValidator.validateEmail,
                  onChanged: (_) => _clearServerErrorsForField('email'),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _phoneController,
                  decoration: InputDecoration(
                    labelText: 'Phone Number',
                    border: const OutlineInputBorder(),
                    errorText: _serverErrors['phone']?.join('\n'),
                    errorMaxLines: 3,
                  ),
                  keyboardType: TextInputType.phone,
                  //validator: (v) => TValidator.validateEmptyText('Phone', v),
                  onChanged: (_) => _clearServerErrorsForField('phone'),
                ),
                const SizedBox(height: 20),

                TextFormField(
                  controller: _passwordController,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    border: const OutlineInputBorder(),
                    errorText: _serverErrors['password']?.join('\n'),
                    errorMaxLines: 5,
                  ),
                  obscureText: true,
                  // validator: TValidator.validatePassword,
                  onChanged: (_) => _clearServerErrorsForField('password'),
                ),
                const SizedBox(height: 32),

                SizedBox(
                  height: 50,
                  child: authState.isLoading
                      ? const Center(child: CircularProgressIndicator())
                      : ElevatedButton(
                          onPressed: _register,
                          style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          child: const Text(
                            'Create Account',
                            style: TextStyle(fontSize: 16),
                          ),
                        ),
                ),

                const SizedBox(height: 16),

                TextButton(
                  onPressed: () => context.go(RoutePath.login),
                  child: const Text("Already have an account? Login"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
