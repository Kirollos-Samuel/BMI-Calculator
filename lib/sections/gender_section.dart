import 'package:bmi_calculator/Widgets/gender_card.dart';
import 'package:flutter/material.dart';

class genderSection extends StatefulWidget {
  genderSection({super.key});

  @override
  State<genderSection> createState() => _genderSectionState();
}

class _genderSectionState extends State<genderSection> {
  bool isMale = false;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Row(
        children: [
          GenderCard(
            text: 'male',
            icon: Icons.male_rounded,
            onPressed: () {
              isMale = true;
            },
            isSelected: isMale,
          ),
          SizedBox(width: 16),
          GenderCard(
            text: 'Female',
            icon: Icons.female_rounded,
            onPressed: () {
              isMale = false;

            },
            isSelected: !isMale,
          ),
        ],
      ),
    );
  }
}
