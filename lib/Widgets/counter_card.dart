import 'package:bmi_calculator/app_color.dart';
import 'package:flutter/material.dart';

class CounterCard extends StatelessWidget {
  const CounterCard({
    super.key,
    required this.text,
    required this.value,
    required this.onAdd,
    required this.onRemove,
  });

  final String text;
  final int value;
  final Function() onAdd;
  final Function() onRemove;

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
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(color: AppColor.whiteColor, fontSize: 18),
              ),
            ),

            Expanded(
              child: Text(
                value.toString(),
                style: TextStyle(color: AppColor.whiteColor, fontSize: 30),
              ),
            ),

            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: AppColor.secondaryColor,
                    ),
                    onPressed: onRemove,
                    icon: Icon(Icons.remove),
                  ),

                  SizedBox(width: 10),

                  IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: AppColor.secondaryColor,
                    ),
                    onPressed: onAdd,
                    icon: Icon(Icons.add),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
