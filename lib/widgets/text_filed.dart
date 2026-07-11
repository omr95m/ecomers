import 'package:ecomers_/consts.dart';
import 'package:flutter/material.dart';

class CostomTexrFiled extends StatelessWidget {
  final String title;
  final IconData icon;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;
  const CostomTexrFiled({
    super.key,
    required this.onChanged,
    required this.title,
    required this.icon,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 30.0),
      child: TextFormField(
        onChanged: onChanged,
        validator: validator,
        cursorColor: mainColor,
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: mainColor),
          hintText: title,

          filled: true,
          fillColor: textfiledColor,
          enabledBorder: outLinDecor(),
          focusedBorder: outLinDecor(),
        ),
      ),
    );
  }

  OutlineInputBorder outLinDecor() {
    return OutlineInputBorder(
      borderSide: BorderSide(color: Colors.white, width: 2),
      borderRadius: BorderRadius.circular(20),
    );
  }
}
