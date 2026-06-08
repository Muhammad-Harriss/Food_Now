import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_text_style.dart';

class AuthFieldWidget extends StatelessWidget {
  final String                label;
  final TextEditingController controller;
  final bool                  isPassword;
  final bool                  isObscure;
  final IconData              icon;
  final TextInputType         keyboard;
  final VoidCallback?         onToggle;

  const AuthFieldWidget({
    super.key,
    required this.label,
    required this.controller,
    this.isPassword = false,
    this.isObscure  = false,
    this.icon       = Icons.person_outline,
    this.keyboard   = TextInputType.text,
    this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller  : controller,
      obscureText : isPassword && !isObscure,
      keyboardType: keyboard,
      style       : AppTextStyles.profileFieldValue,
      decoration  : InputDecoration(
        labelText  : label,
        labelStyle : AppTextStyles.profileFieldLabel,
        prefixIcon : Icon(icon, color: AppColors.textGrey, size: 20),
        suffixIcon : isPassword
            ? GestureDetector(
                onTap: onToggle,
                child: Icon(
                  isObscure
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: AppColors.textGrey,
                  size : 20,
                ),
              )
            : null,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide  : const BorderSide(color: AppColors.borderColor),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide  : const BorderSide(color: AppColors.borderColor),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide  : const BorderSide(
            color: AppColors.primary,
            width: 1.5,
          ),
        ),
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical  : 16,
        ),
      ),
    );
  }
}