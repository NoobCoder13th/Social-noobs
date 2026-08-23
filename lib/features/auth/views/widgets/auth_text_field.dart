import 'package:flutter/material.dart';
import 'package:social_noobs/themes/theme.dart';

class AuthTextField extends StatefulWidget {
  final String title;
  final String hintText;
  final TextEditingController controller;
  final bool obscureText;
  final IconData leadingIcon;
  final IconData? trailingIcon;
  final String? Function(String?)? formValidator;

  const AuthTextField({
    super.key,
    required this.title,
    required this.hintText,
    required this.controller,
    this.obscureText = false,
    required this.leadingIcon,
    this.trailingIcon,
    this.formValidator,
  });

  @override
  State<AuthTextField> createState() => _AuthTextFieldState();
}

class _AuthTextFieldState extends State<AuthTextField> {
  late bool _obscureText;

  @override
  void initState() {
    super.initState();
    _obscureText = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      obscureText: _obscureText,
      validator: widget.formValidator,
      style: TextStyle(color: context.textColor),
      cursorColor: context.textColor,
      decoration: InputDecoration(
        labelText: widget.title,
        hintText: widget.hintText,

        labelStyle: TextStyle(color: context.textMuted),

        hintStyle: TextStyle(color: context.textMuted),

        prefixIcon: Icon(widget.leadingIcon, color: context.textMuted),

        suffixIcon: widget.obscureText
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _obscureText = !_obscureText;
                  });
                },
                icon: Icon(
                  _obscureText
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                  color: context.textMuted,
                ),
              )
            : widget.trailingIcon != null
            ? Icon(widget.trailingIcon, color: context.textMuted)
            : null,

        filled: true,
        fillColor: context.mainBg,

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.border),
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.border),
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: context.textColor, width: 1.5),
        ),

        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red),
        ),

        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide(color: Colors.red, width: 1.5),
        ),
      ),
    );
  }
}
