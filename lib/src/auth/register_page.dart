import 'package:platinum/utils/widgets/buttons/filled_loading_button.dart';

import '../../common_lib.dart';
import '../../data/providers/register_provider.dart';
import 'package:flutter/material.dart';

class RegisterPage extends StatefulHookConsumerWidget {
  const RegisterPage({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _RegisterPageState();
}

class _RegisterPageState extends ConsumerState<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _nationalCardIdController = TextEditingController();
  final _dateOfBirthController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();

  String? _selectedSex;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _nationalCardIdController.dispose();
    _dateOfBirthController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  Future<void> _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      final registerData = {
        'name': _nameController.text.trim(),
        'email': _emailController.text.trim(),
        'nationalCardId': _nationalCardIdController.text.trim(),
        'dateOfBirth': _dateOfBirthController.text.trim(),
        'sex': _selectedSex,
        'password': _passwordController.text,
      };

      try {
        final _ = await ref.read(registerProvider.notifier).run(registerData);
        if (mounted) {
          context.go(RoutesDocument.home);
          context.showSuccessSnackBar('Registration successful!');
        }
      } catch (error) {
        if (mounted) {
          context.showErrorSnackBar(error.toString());
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Form(
            key: _formKey,
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 40),
                  const Text(
                    'Create Account',
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.black87),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sign up to get started with Platinum',
                    style: TextStyle(fontSize: 16, color: Colors.grey[600]),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),

                  _buildSectionTitle('Full Name'),
                  CustomTextFormField(
                    controller: _nameController,
                    hintText: 'Enter your full name',
                    prefixIcon: Icon(Icons.person, color: Theme.of(context).colorScheme.primary),
                    textInputAction: TextInputAction.next,
                    validator: context.validator.required().build(),
                  ),
                  const SizedBox(height: 8),

                  _buildSectionTitle('Email'),
                  CustomTextFormField(
                    controller: _emailController,
                    hintText: 'Enter your email address',
                    prefixIcon: Icon(Icons.email, color: Theme.of(context).colorScheme.primary),
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: context.validator.email().required().build(),
                  ),
                  const SizedBox(height: 8),

                  _buildSectionTitle('National Card ID'),
                  CustomTextFormField(
                    controller: _nationalCardIdController,
                    hintText: 'Enter your national card ID',
                    prefixIcon: Icon(Icons.credit_card, color: Theme.of(context).colorScheme.primary),
                    textInputAction: TextInputAction.next,
                    validator: context.validator.required().build(),
                  ),
                  const SizedBox(height: 8),
                  _buildSectionTitle('Date of Birth'),
                  CustomTextFormField(
                    controller: _dateOfBirthController,
                    hintText: 'Select your date of birth',
                    prefixIcon: Icon(Icons.calendar_today, color: Theme.of(context).colorScheme.primary),
                    readOnly: true,
                    onTap: _selectDateOfBirth,
                    validator: context.validator.required().build(),
                  ),
                  const SizedBox(height: 8),

                  // Sex Field
                  _buildSectionTitle('Sex'),
                  _buildSexDropdown(),
                  const SizedBox(height: 8),

                  _buildSectionTitle('Password'),
                  PasswordFormField(
                    label: 'Password',
                    controller: _passwordController,
                    hintText: 'Create a password',
                    validator: context.validator.minLength(6).required().build(),
                  ),
                  const SizedBox(height: 8),

                  _buildSectionTitle('Confirm Password'),
                  PasswordFormField(
                    label: 'Confirm Password',
                    controller: _confirmPasswordController,
                    hintText: 'Confirm your password',
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if (value != _passwordController.text) {
                        return 'Passwords do not match';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 32),

                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: FilledLoadingButton(
                      onPressed: _handleRegister,
                      isLoading: ref.watch(registerProvider).isLoading,

                      child: const Text(
                        'Create Account',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),

                  // Sign In Link
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Already have an account?', style: TextStyle(color: Colors.grey[600])),
                      TextButton(
                        onPressed: () => context.go(RoutesDocument.login),
                        child: Text(
                          'Sign In',
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title,
          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600, color: Colors.black87),
        ),
      ),
    );
  }

  Future<void> _selectDateOfBirth() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now().subtract(const Duration(days: 365 * 18)), // Default to 18 years ago
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: Theme.of(
              context,
            ).colorScheme.copyWith(primary: Theme.of(context).colorScheme.primary),
          ),
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        _dateOfBirthController.text = '${picked.day}/${picked.month}/${picked.year}';
      });
    }
  }

  Widget _buildSexDropdown() {
    return DropdownButtonFormField<String>(
      value: _selectedSex,
      decoration: InputDecoration(
        hintText: 'Select your sex',
        prefixIcon: Icon(Icons.person_outline, color: Theme.of(context).colorScheme.primary),
        filled: true,
        fillColor: Colors.grey[50],
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.grey[300]!),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary, width: 2),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(color: Colors.red, width: 2),
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      ),
      items: const [
        DropdownMenuItem(value: 'Male', child: Text('Male')),
        DropdownMenuItem(value: 'Female', child: Text('Female')),
        DropdownMenuItem(value: 'Other', child: Text('Other')),
        DropdownMenuItem(value: 'Prefer not to say', child: Text('Prefer not to say')),
      ],
      onChanged: (String? newValue) {
        setState(() {
          _selectedSex = newValue;
        });
      },
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please select your sex';
        }
        return null;
      },
    );
  }
}
