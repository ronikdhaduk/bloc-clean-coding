import 'package:bloc_clean_coding/config/color/colors.dart';
import 'package:flutter/material.dart';

class RoundButton extends StatelessWidget {
  final String title;
  final VoidCallback onPres;
  final double height;
  final TextStyle? textStyle;
  const RoundButton({super.key,this.height = 40,this.textStyle, required this.title, required this.onPres});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onPres,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: AppColors.buttonColor,
          borderRadius: BorderRadius.circular(10)
        ),
        child: Center(
          child: Text(title, style: textStyle,),
        ),
      ),
    );
  }
}
