import 'package:bmi_calculator/Widgets/counter_card.dart';
import 'package:bmi_calculator/Widgets/height_selection.dart';
import 'package:bmi_calculator/app_color.dart';
import 'package:bmi_calculator/sections/ResultScreen.dart';
import 'package:bmi_calculator/sections/gender_section.dart';
import 'package:flutter/material.dart';

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  int weight = 60;
  int age = 15;
  int height = 160;
  bool isMale = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        backgroundColor: Color(0xff0a0c21),
        appBar: AppBar(
          backgroundColor: Color(0xff0a0c21),
          title: Text(
            'BMI Calculator',
            style: TextStyle(color: AppColor.whiteColor),
          ),
        ),
        body: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              //Male and Female
              genderSection(),
              SizedBox(height: 20),

              // Height slider
              heightSelection(),
              SizedBox(height: 20),

              // Weight and age
              Expanded(
                child: Row(
                  children: [
                    CounterCard(
                      text: 'weight',
                      value: weight,
                      onAdd: () {
                        setState(() {
                          weight++;
                        });
                      },
                      onRemove: () {
                        if (weight > 0) {
                          setState(() {
                            weight--;
                          });
                        }
                      },
                    ),

                    SizedBox(width: 16),

                    CounterCard(
                      text: 'Age',
                      value: age,
                      onAdd: () {
                        setState(() {
                          age++;
                        });
                      },
                      onRemove: () {
                        if (age > 0) {
                          setState(() {
                            age--;
                          });
                        }
                      },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 20),

              //Calculate
              Builder(
                builder: (context) {
                  return ElevatedButton(
                    onPressed: () {
                      var res = weight / ((height / 100) * (height / 100));
                  
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => ResultScreen(res: res),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: AppColor.primaryColor,
                      minimumSize: Size(double.infinity, 50),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      'Calculate BMI',
                      style: TextStyle(color: AppColor.whiteColor),
                    ),
                  );
                }
              ),
            ],
          ),
        ),
      ),
    );
  }
}
