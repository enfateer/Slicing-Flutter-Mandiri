import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomButton extends StatelessWidget {
  final String textButton;
  final VoidCallback onPressed;
  final Color colorBtn;
  final Color colorText;
  final double radiusBorder;
  final double textBtn;
  final double widthBtn;
  final double heightBtn;

  const CustomButton({
    super.key,
    required this.textButton,
    required this.onPressed,
    this.colorBtn = Colors.black,
    this.colorText = Colors.white,
    this.radiusBorder = 20,
    this.textBtn = 20,
    this.widthBtn = double.infinity,
    this.heightBtn = 50,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: heightBtn,
      width: widthBtn,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: colorBtn,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(radiusBorder),
          ),
        ),
        child: Text(
          textButton,

          style: GoogleFonts.dmSans(
            fontWeight: FontWeight.bold,

            fontSize: 12,
            color: colorText,
          ),
        ),
      ),
    );
  }
}
