import 'package:bmi_app/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';

class ResultScreenBmi extends StatelessWidget {
  ResultScreenBmi({super.key, required this.calculateBmi});
  double calculateBmi;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff1c2135),
      appBar: CustomAppBar(title: 'BMI Calculator'),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(height: 20),
            Text(
              "Your Result",
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Color(0xffffffff),
              ),
            ),

            Expanded(
              child: Container(
                margin: EdgeInsets.all(50),
                padding: EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Color(0xff333244),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  spacing: 30,
                  children: [
                    Text(
                      "Your BMI is",
                      style: TextStyle(
                        color: Color(0xff8B8c9E),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      calculateBmi.round().toString(),
                      style: TextStyle(
                        color: Color(0xffffffff),
                        fontSize: 40,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    Text(
                      resultBmi(),
                      style: TextStyle(
                        color: Color(0xff8B8c9E),
                        fontSize: 30,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: MaterialButton(
        padding: EdgeInsets.all(25),
        color: Color(0xffE83D67),
        onPressed: () {
          Navigator.of(context).pop();
        },
        child: Text(
          "Re-Calculate",
          style: TextStyle(
            color: Color(0xffffffff),
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  String resultBmi() {
    if (calculateBmi < 18.5) {
      return 'Underweight';
    } else if (calculateBmi < 25) {
      return 'Normal';
    } else if (calculateBmi < 30) {
      return 'Overweight';
    } else {
      return 'Obese';
    }
  }
}
