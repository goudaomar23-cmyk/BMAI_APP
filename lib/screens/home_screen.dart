import 'dart:math';

import 'package:bmi_app/screens/result_screen_bmi.dart';
import 'package:bmi_app/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  // ignore: prefer_const_constructors_in_immutables
  HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool isMale = true;

  double height = 180.0;

  int weight = 60;

  int age = 25;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1c2135),
      appBar: CustomAppBar(title: 'BMI Calculator'),

      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          spacing: 10,
          children: [
            //section1
            Expanded(
              child: Row(
                spacing: 15,
                children: [
                  GenderSelectWidget(
                    imagePathPng: "assets/icons/male_icon.png",
                    genderText: "Male",
                    isSelected: isMale,
                    onTap: () {
                      isMale = true;
                      setState(() {});
                    },
                  ),
                  GenderSelectWidget(
                    imagePathPng: "assets/icons/female_icon.png",
                    genderText: "Female",
                    isSelected: !isMale,
                    onTap: () {
                      isMale = false;
                      setState(() {});
                    },
                  ),
                ],
              ),
            ),

            //section2
            Expanded(
              child: Container(
                padding: EdgeInsets.all(15),
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  children: [
                    Text(
                      "Height",
                      style: TextStyle(
                        color: Color(0xff8B8c9E),
                        fontSize: 20,
                        fontWeight: FontWeight.w400,
                      ),
                    ),

                    Text.rich(
                      TextSpan(
                        text: height.toInt().toString(),
                        style: TextStyle(
                          color: Color(0xffffffff),
                          fontSize: 40,
                          fontWeight: FontWeight.w700,
                        ),
                        children: [
                          TextSpan(
                            text: "cm",
                            style: TextStyle(
                              color: Color(0xff8B8c9E),
                              fontSize: 20,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Slider(
                      value: height,
                      onChanged: (height) {
                        this.height = height;
                        setState(() {});
                      },
                      min: 50,
                      max: 220,
                      activeColor: Color(0xffeb1555),
                      inactiveColor: Color(0xff8B8c9E),
                    ),

                    SizedBox(height: 16),
                  ],
                ),
              ),
            ),
            //section3
            Expanded(
              child: Row(
                children: [
                  UserInfo(
                    userInfoText: "Weight",
                    userInfoValue: weight.toString(),
                    onPressedAdd: () {
                      weight++;
                      setState(() {});
                    },
                    onPressedRemove: () {
                      if (weight > 0) {
                        weight--;
                        setState(() {});
                      }
                    },
                  ),
                  SizedBox(width: 15),
                  UserInfo(
                    userInfoText: "Age",
                    userInfoValue: age.toString(),
                    onPressedAdd: () {
                      age++;
                      setState(() {});
                    },
                    onPressedRemove: () {
                      if (age > 0) {
                        age--;
                        setState(() {});
                      }
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: MaterialButton(
        padding: EdgeInsets.all(25),
        color: Color(0xffE83D67),
        onPressed: () {
          // ignore: unused_element
          double calculateBmi() => (weight / pow(height / 100, 2));

          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) =>
                  ResultScreenBmi(calculateBmi: calculateBmi()),
            ),
          );
        },

        child: Text(
          "Calculate",
          style: TextStyle(
            color: Color(0xffffffff),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class UserInfo extends StatelessWidget {
  UserInfo({
    super.key,
    required this.userInfoText,
    required this.userInfoValue,
    this.onPressedAdd,
    this.onPressedRemove,
  });
  String userInfoText;
  String userInfoValue;
  void Function()? onPressedAdd;
  void Function()? onPressedRemove;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          color: Color(0xff333244),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              userInfoText,
              style: TextStyle(
                color: Color(0xff8B8c9E),
                fontSize: 20,
                fontWeight: FontWeight.w400,
              ),
            ),
            SizedBox(height: 4),
            Text(
              userInfoValue,
              style: TextStyle(
                color: Color(0xffffffff),
                fontSize: 35,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 10),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                FloatingActionButton(
                  mini: true,
                  heroTag: null,
                  backgroundColor: Color(0xff8B8c9E),
                  shape: CircleBorder(),
                  onPressed: onPressedAdd,
                  child: Icon(Icons.add, color: Color(0xFFffffff)),
                ),
                FloatingActionButton(
                  mini: true,
                  heroTag: null,
                  backgroundColor: Color(0xff8B8c9E),
                  shape: CircleBorder(),
                  onPressed: onPressedRemove,
                  child: Icon(Icons.remove, color: Color(0xFFffffff)),
                ),
              ],
            ),

            SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

// ignore: must_be_immutable
class GenderSelectWidget extends StatelessWidget {
  GenderSelectWidget({
    super.key,
    required this.imagePathPng,
    required this.genderText,
    required this.isSelected,
    this.onTap,
  });
  String imagePathPng;
  String genderText;
  void Function()? onTap;
  bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? Color(0xff24263b) : Color(0xff333244),
            borderRadius: BorderRadius.circular(12),
          ),
          padding: EdgeInsets.symmetric(horizontal: 5),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(imagePathPng),
              Text(
                genderText,
                style: TextStyle(
                  color: Color(0xff8B8c9E),
                  fontSize: 20,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}
