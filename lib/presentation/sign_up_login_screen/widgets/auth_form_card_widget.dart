import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../core/app_export.dart';
import '../../../theme/app_theme.dart';
import '../../../widgets/custom_icon_widget.dart';

// V5 Glassmorphism FormField — BackdropFilter blur + semi-transparent frosted — LOCKED

class AuthFormCardWidget extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final TextEditingController nameController;
  final bool isSignUp;
  final bool isLoading;
  final String selectedRole;
  final List<String> roles;
  final ValueChanged<String> onRoleChanged;
  final VoidCallback onSubmit;

  const AuthFormCardWidget({
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    required this.nameController,
    required this.isSignUp,
    required this.isLoading,
    required this.selectedRole,
    required this.roles,
    required this.onRoleChanged,
    required this.onSubmit,
    super.key,
  });

  @override
  State<AuthFormCardWidget> createState() => _AuthFormCardWidgetState();
}

class _AuthFormCardWidgetState extends State<AuthFormCardWidget> {
  bool _obscurePassword = true;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.glassWhite,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.glassBorder, width: 1),
          ),
          padding: const EdgeInsets.all(20),
          child: Form(
            key: widget.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (widget.isSignUp) ...[
                  _buildLabel('Full Name'),
                  const SizedBox(height: 6),
                  _buildGlassField(
                    controller: widget.nameController,
                    hint: 'Rajesh Kumar',
                    iconName: 'person_outline',
                    validator: (v) =>
                        (v == null || v.isEmpty) ? 'Enter your name' : null,
                  ),
                  const SizedBox(height: 16),
                ],
                _buildLabel('Email Address'),
                const SizedBox(height: 6),
                _buildGlassField(
                  controller: widget.emailController,
                  hint: 'rajesh.kumar@smartfarm.in',
                  iconName: 'mail_outline',
                  keyboardType: TextInputType.emailAddress,
                  validator: (v) {
                    if (v == null || v.isEmpty) return 'Enter email address';
                    if (!v.contains('@')) return 'Enter a valid email';
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                _buildLabel('Password'),
                const SizedBox(height: 6),
                _buildPasswordField(),
                if (widget.isSignUp) ...[
                  const SizedBox(height: 20),
                  _buildLabel('Your Role'),
                  const SizedBox(height: 10),
                  _buildRoleChips(),
                ],
                const SizedBox(height: 24),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: widget.isLoading ? null : widget.onSubmit,
                    child: widget.isLoading
                        ? const SizedBox(
                            height: 20,
                            width: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Color(0xFF052E16),
                            ),
                          )
                        : Text(widget.isSignUp ? 'Create Account' : 'Sign In'),
                  ),
                ),
                if (!widget.isSignUp) ...[
                  const SizedBox(height: 12),
                  Center(
                    child: GestureDetector(
                      onTap: () {},
                      child: const Text(
                        'Forgot Password?',
                        style: TextStyle(
                          color: AppTheme.primary,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: AppTheme.textSecondary,
        fontSize: 12,
        fontWeight: FontWeight.w600,
        letterSpacing: 0.3,
      ),
    );
  }

  Widget _buildGlassField({
    required TextEditingController controller,
    required String hint,
    required String iconName,
    TextInputType? keyboardType,
    String? Function(String?)? validator,
  }) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          validator: validator,
          style: const TextStyle(
            color: AppTheme.textPrimary,
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
          decoration: InputDecoration(
            hintText: hint,
            prefixIcon: Padding(
              padding: const EdgeInsets.all(12),
              child: CustomIconWidget(
                iconName: iconName,
                color: AppTheme.textMuted,
                size: 18,
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPasswordField() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: TextFormField(
          controller: widget.passwordController,
          obscureText: _obscurePassword,
          validator: (v) {
            if (v == null || v.isEmpty) return 'Enter password';
            if (v.length < 6) return 'Password must be at least 6 characters';
            return null;
          },
          style: const TextStyle(color: AppTheme.textPrimary, fontSize: 15),
          decoration: InputDecoration(
            hintText: '••••••••',
            prefixIcon: const Padding(
              padding: EdgeInsets.all(12),
              child: CustomIconWidget(
                iconName: 'lock_outline',
                color: AppTheme.textMuted,
                size: 18,
              ),
            ),
            suffixIcon: GestureDetector(
              onTap: () => setState(() => _obscurePassword = !_obscurePassword),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: CustomIconWidget(
                  iconName: _obscurePassword ? 'visibility_off' : 'visibility',
                  color: AppTheme.textMuted,
                  size: 18,
                ),
              ),
            ),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 16,
              vertical: 14,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildRoleChips() {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: widget.roles.map((role) {
        final isSelected = widget.selectedRole == role;
        return GestureDetector(
          onTap: () => widget.onRoleChanged(role),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected
                  ? AppTheme.primary.withAlpha(51)
                  : AppTheme.glassWhite,
              borderRadius: BorderRadius.circular(999),
              border: Border.all(
                color: isSelected ? AppTheme.primary : AppTheme.glassBorder,
                width: isSelected ? 1.5 : 1,
              ),
            ),
            child: Text(
              role,
              style: TextStyle(
                color: isSelected ? AppTheme.primary : AppTheme.textSecondary,
                fontSize: 12,
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
