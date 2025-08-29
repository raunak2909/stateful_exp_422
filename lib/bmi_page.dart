import 'package:flutter/material.dart';

class BmiPage extends StatefulWidget {
  const BmiPage({super.key});

  @override
  State<BmiPage> createState() => _BmiPageState();
}

class _BmiPageState extends State<BmiPage> {

  TextEditingController wtController = TextEditingController();
  TextEditingController htFtController = TextEditingController();
  TextEditingController htInchController = TextEditingController();

  String result = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text("BMI", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
              SizedBox(
                height: 11,
              ),
              TextField(
                controller: wtController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21),
                    ),
                    labelText: "Weight",
                    hintText: "Enter your Weight"
                ),
              ),
              SizedBox(
                height: 11,
              ),
              TextField(
                controller: htFtController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21),
                    ),
                    labelText: "Feet",
                    hintText: "Enter your feet"
                ),
              ),
              SizedBox(
                height: 11,
              ),
              TextField(
                controller: htInchController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21),
                    ),
                    labelText: "Inch",
                    hintText: "Enter your inch"
                ),
              ),
              SizedBox(
                height: 11,
              ),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(onPressed: (){

                  double wt = double.parse(wtController.text);
                  int feet = int.parse(htFtController.text);
                  int inch = int.parse(htInchController.text);

                  num totalInch = (feet * 12) + inch;

                  num totalCM = totalInch * 2.54;

                  num totalM = totalCM / 100;

                  num bmi = wt/(totalM*totalM);

                  result = "Your BMI is ${bmi.toStringAsFixed(2)}";

                  setState(() {

                  });

                }, child: Text("Calculate")),
              ),
              SizedBox(
                height: 11,
              ),
              result!="" ? Text('Result : $result', style: TextStyle(fontSize: 16,),) : Container()
            ],
          ),
        ),
      ),
    );
  }
}
