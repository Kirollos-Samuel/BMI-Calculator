import 'package:bmi_calculator/app_color.dart';
import 'package:flutter/material.dart';

class GenderCard extends StatelessWidget {
  const GenderCard({
    super.key,
    required this.icon,
    required this.text,
    required this.onPressed,
    this.isSelected = false,
  });
  final String text;
  final IconData icon;
  final bool isSelected ;
  final Function() onPressed;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? AppColor.primaryColor : AppColor.cardColor,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(icon, color: AppColor.whiteColor, size: 80),
                SizedBox(height: 8),
                Text(text, style: TextStyle(color: AppColor.whiteColor)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
