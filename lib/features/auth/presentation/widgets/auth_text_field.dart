import 'package:flutter/material.dart';

import '../../../../core/extensions/widgets_extensions.dart';
import '../../../../core/theme/text_style.dart';

class AuthTextField extends StatefulWidget {
  const AuthTextField({
    super.key,
    this.label,
    this.hintText,
    this.isPassword = false,
    this.prefixIcon,
    this.controller,
    this.validator,
    this.keyboardType,
    this.textInputAction,
  });

  final String? label, hintText;
  final bool isPassword;
  final IconData? prefixIcon;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  bool _obscure = true;

  void _toggleObscure() => setState(() => _obscure = !_obscure);

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .start,
      spacing: 8,
      children: [
        if (widget.label != null)
          Text(widget.label!, style: AppTextStyles.label14SemiBold),
        TextFormField(
          controller: widget.controller,
          validator: widget.validator,
          keyboardType: widget.keyboardType,
          textInputAction: widget.textInputAction,
          obscureText: widget.isPassword && _obscure,
          autocorrect: !widget.isPassword,
          enableSuggestions: !widget.isPassword,
          decoration: InputDecoration(
            hintText: widget.hintText,
            prefixIcon: Icon(widget.prefixIcon).paddingSym(h: 15),
            suffixIcon: widget.isPassword
                ? IconButton(
                    // tooltip: _obscure ? 'Show password' : 'Hide password',
                    icon: Icon(
                      _obscure ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: _toggleObscure,
                  ).paddingSym(h: 10)
                : null,
          ),
        ),
      ],
    );
  }
}
