import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../config/app_colors.dart';
import '../../config/app_text_styles.dart';
import '../../config/app_constants.dart';
import '../../components/custom_button.dart';
import '../../components/custom_text_field.dart';
import '../../providers/auth_provider.dart';

/// Halaman SignInScreen menangani antarmuka Login.
/// Halaman ini akan mengumpulkan teks dari input Email dan Password, 
/// lalu mengirimkannya ke AuthProvider untuk diproses.
class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  /// Fungsi ini dipanggil ketika tombol "Sign In" ditekan.
  /// Di sini kita akan memanggil fungsi `login` dari AuthProvider.
  /// Jika tidak ada pesan error yang dikembalikan (null), maka login berhasil
  /// dan pengguna akan dipindahkan ke halaman Utama (Home).
  void _signIn() async {
    // Memastikan form tidak kosong dan valid
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      final error = await context.read<AuthProvider>().login(
        _emailController.text.trim(),
        _passwordController.text,
      );

      if (mounted) {
        setState(() => _isLoading = false);
        if (error == null) {
          Navigator.pushReplacementNamed(context, AppConstants.routeMain);
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(error)),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.surface,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 32),
                // Header
                Text('Welcome Back!', style: AppTextStyles.headlineLarge),
                const SizedBox(height: 8),
                Text(
                  'Sign in to continue your adventure.',
                  style: AppTextStyles.bodyMedium,
                ),
                const SizedBox(height: 36),

                // Email field
                CustomTextField(
                  label: 'Email',
                  hint: 'Enter your email',
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  prefixIcon: Icon(Icons.mail_outline_rounded,
                      color: AppColors.textHint, size: 20),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Email is required';
                    if (!v.contains('@')) return 'Enter a valid email';
                    return null;
                  },
                ),
                const SizedBox(height: 20),

                // Password field
                CustomTextField(
                  label: 'Password',
                  hint: 'Enter your password',
                  controller: _passwordController,
                  isPassword: true,
                  prefixIcon: Icon(Icons.lock_outline_rounded,
                      color: AppColors.textHint, size: 20),
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Password is required';
                    if (v.length < 6) return 'Min 6 characters';
                    return null;
                  },
                ),
                const SizedBox(height: 12),

                // Forgot password
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () => Navigator.pushNamed(
                        context, AppConstants.routeForgotPassword),
                    child: Text('Forgot Password?',
                        style: AppTextStyles.labelLarge
                            .copyWith(fontSize: 13)),
                  ),
                ),
                const SizedBox(height: 24),

                // Sign In button
                CustomButton(
                  text: 'Sign In',
                  onPressed: _signIn,
                  isLoading: _isLoading,
                ),
                const SizedBox(height: 28),

                // Divider
                Row(
                  children: [
                    const Expanded(child: Divider()),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: Text('Or continue with',
                          style: AppTextStyles.bodySmall),
                    ),
                    const Expanded(child: Divider()),
                  ],
                ),
                const SizedBox(height: 24),

                // Social buttons
                Row(
                  children: [
                    Expanded(
                        child: _SocialButton(
                            icon: Icons.g_mobiledata_rounded,
                            label: 'Google')),
                    const SizedBox(width: 16),
                    Expanded(
                        child: _SocialButton(
                            icon: Icons.facebook_rounded,
                            label: 'Facebook')),
                  ],
                ),
                const SizedBox(height: 32),

                // Sign up link
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Don't have an account? ",
                        style: AppTextStyles.bodySmall),
                    GestureDetector(
                      onTap: () => Navigator.pushNamed(
                          context, AppConstants.routeSignUp),
                      child: Text('Sign Up',
                          style: AppTextStyles.labelLarge
                              .copyWith(fontSize: 13)),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SocialButton extends StatelessWidget {
  final IconData icon;
  final String label;

  const _SocialButton({required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 52,
      decoration: BoxDecoration(
        color: AppColors.inputFill,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.inputBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: AppColors.textPrimary, size: 24),
          const SizedBox(width: 8),
          Text(label, style: AppTextStyles.titleSmall),
        ],
      ),
    );
  }
}
