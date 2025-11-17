import 'package:flutter/material.dart';

class MTextfield extends StatefulWidget {
  final String? hint;
  final TextEditingController controller;
  final bool? password;
  final Function(String)? onSubmited;
  final TextInputType? textInputType;
  final  suffixIcon;
  // final  String? prefixText;
  const MTextfield({
    Key? key,
    // this.prefixText,
    this.hint,
    required this.controller,
    this.password,
    this.onSubmited,
    this.textInputType,
     this.suffixIcon,
  }) : super(key: key);

  @override
  State<StatefulWidget> createState() {
    return _MTextFieldState();
  }
}

class _MTextFieldState extends State<MTextfield> {
  bool? password;

  @override
  void initState() {
    super.initState();
    password = widget.password;
  }

  @override
  Widget build(BuildContext context) {
    return TextField(
      obscureText: password == false,
      onSubmitted: widget.onSubmited,
      keyboardType: widget.textInputType,
      controller: widget.controller,
      decoration: InputDecoration(
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(32)),
        // prefixText: widget.prefixText,

        hintText: widget.hint,
        suffixIcon:
            password != null
                ? IconButton(
                  onPressed: () {
                    setState(() {
                      password = !password!;
                    });
                  },
                  icon: Icon(
                    password == true ? Icons.visibility : Icons.visibility_off,
                  ),
                )
                : null,
      ),
    );
  }
}