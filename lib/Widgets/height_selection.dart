import 'package:bmi_calculator/app_color.dart';
import 'package:flutter/material.dart';

class heightSelection extends StatefulWidget {
  const heightSelection({super.key});

  @override
  State<heightSelection> createState() => _heightSelectionState();
}

class _heightSelectionState extends State<heightSelection> {
  int height = 160;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        decoration: BoxDecoration(
          color: AppColor.cardColor,
          borderRadius: BorderRadius.circular(10),
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Height', style: TextStyle(color: AppColor.whiteColor)),

            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text(
                  height.toString(),
                  style: TextStyle(
                    color: AppColor.whiteColor,
                    fontWeight: FontWeight.w900,
                    fontSize: 30,
                  ),
                ),
                Text(
                  'cm',
                  style: TextStyle(
                    color: AppColor.secondaryColor,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
            Slider(
              value: height.toDouble(),
              min: 75,
              inactiveColor: AppColor.secondaryColor,
              activeColor: AppColor.primaryColor,
              max: 230,
              onChanged: (item) {
                setState(() {
                  height = item.toInt();
                });
              },
            ),
          ],
        ),
      ),
    );
  }
}
