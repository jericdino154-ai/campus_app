
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'home_tabs.dart';

String? requiredField(String? v) =>
    (v == null || v.trim().isEmpty) ? 'Required' : null;

String? validateEmail(String? v) {
  if (requiredField(v) != null) return 'Required';
  return RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(v!.trim())
      ? null
      : 'Enter a valid email';
}

final _studentNo = RegExp(r'^\d{4}-\d{5}$');

String? validateStudentNo(String? v) {
  if (requiredField(v) != null) return 'Required';
  return _studentNo.hasMatch(v!.trim())
      ? null
      : 'Use the format 2024-12345';
}

String? validatePassword(String? v) {
  if (requiredField(v) != null) return 'Required';
  return v!.length >= 8 ? null : 'At least 8 characters';
}

String? validateConfirmPassword(String? v, String password) {
  if (requiredField(v) != null) return 'Required';
  return v == password ? null : 'Passwords do not match';
}

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _studentController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();

  bool _isLoading = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _studentController.dispose();
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  
Future<void> _submit() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() => _isLoading = true);

  await Future.delayed(const Duration(seconds: 1));

  if (!mounted) return;

  signedUpName = _nameController.text.trim();

  setState(() => _isLoading = false);

  ScaffoldMessenger.of(context).showSnackBar(
    const SnackBar(content: Text('Account created')),
  );

  context.go('/');
}


  Widget _field({
    required String label,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboard = TextInputType.text,
    bool obscure = false,
    String? hint,
    Iterable<String>? autofill,
    TextInputAction action = TextInputAction.next,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboard,
        obscureText: obscure,
        textInputAction: action,
        autofillHints: autofill,
        validator: validator,
        decoration: InputDecoration(
          labelText: label,
          hintText: hint,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Campus App Registration')),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 450),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const Icon(Icons.school, size: 65, color: Colors.blue),
                  const SizedBox(height: 12),
                  const Text(
                    'Create Account',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 24),

                  _field(
                    label: 'Full Name',
                    controller: _nameController,
                    validator: requiredField,
                    autofill: const [AutofillHints.name],
                  ),

                  _field(
                    label: 'Email',
                    controller: _emailController,
                    validator: validateEmail,
                    keyboard: TextInputType.emailAddress,
                    autofill: const [AutofillHints.email],
                  ),

                  _field(
                    label: 'Student Number',
                    controller: _studentController,
                    validator: validateStudentNo,
                    hint: '2024-12345',
                  ),

                  _field(
                    label: 'Password',
                    controller: _passwordController,
                    validator: validatePassword,
                    obscure: true,
                    autofill: const [AutofillHints.newPassword],
                  ),

                  _field(
                    label: 'Confirm Password',
                    controller: _confirmController,
                    validator: (v) => validateConfirmPassword(
                      v,
                      _passwordController.text,
                    ),
                    obscure: true,
                    autofill: const [AutofillHints.newPassword],
                    action: TextInputAction.done,
                  ),

                  const SizedBox(height: 12),

                  ElevatedButton(
                    onPressed: _isLoading ? null : _submit,
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.all(16),
                    ),
                    child: _isLoading
                        ? const CircularProgressIndicator()
                        : const Text('SIGN UP'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
