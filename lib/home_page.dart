import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  String? name;
  @override
  State<StatefulWidget> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {


  void calculate({int flag = 1}){
    if(no1Controller.text.isNotEmpty && no2Controller.text.isNotEmpty){
      double no1 = double.parse(no1Controller.text);
      double no2 = double.parse(no2Controller.text);

      if(flag==1){
        ///add
        num sum = no1+no2;
        result = "The Sum is $sum";
      } else if(flag==2){
        ///sub
        num diff = no1>no2 ? no1-no2 : no2-no1;
        result = "The difference is $diff";
      } else if(flag==3){
        ///mul
        num product = no1*no2;
        result = "The product is $product";
      } else if(flag==4){
        ///div
        num division = no1/no2;
        result = "The division is ${division.toStringAsFixed(2)}";
      } else {
        result = "Please choose an OPERATOR before tapping calculate!!";
      }
    } else {
      result = "Please enter both numbers!!";
    }
    no1Controller.clear();
    no2Controller.clear();

    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    print("build method called${widget.name}");
    return Scaffold(
      appBar: AppBar(title: Text('Home')),
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11.0),
          child: Column(
            children: [
              Text("Calculator", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
              SizedBox(
                height: 11,
              ),
              TextField(
                controller: no1Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(21),
                  ),
                  labelText: "No 1*",
                  hintText: "Enter No 1"
                ),
              ),
              SizedBox(
                height: 11,
              ),
              TextField(
                controller: no2Controller,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(21),
                    ),
                    labelText: "No 2*",
                    hintText: "Enter No 2"
                ),
              ),
              SizedBox(
                height: 11,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  OutlinedButton(onPressed: (){
                    selectedOperator = 1;
                    setState(() {

                    });
                  }, child: Text("+"), style: OutlinedButton.styleFrom(
                    backgroundColor: selectedOperator==1 ? Colors.blue : Colors.transparent,
                    foregroundColor: selectedOperator==1 ? Colors.white : Colors.black,
                  ),),
                  OutlinedButton(onPressed: (){
                    selectedOperator = 2;
                    setState(() {

                    });
                  }, child: Text("-"), style: OutlinedButton.styleFrom(
                    backgroundColor: selectedOperator==2 ? Colors.blue : Colors.transparent,
                    foregroundColor: selectedOperator==2 ? Colors.white : Colors.black,
                  ),),
                  OutlinedButton(onPressed: (){
                    selectedOperator = 3;
                    setState(() {

                    });
                  }, child: Text("*"), style: OutlinedButton.styleFrom(
                    backgroundColor: selectedOperator==3 ? Colors.blue : Colors.transparent,
                    foregroundColor: selectedOperator==3 ? Colors.white : Colors.black,
                  ),),
                  OutlinedButton(onPressed: (){
                    selectedOperator = 4;
                    setState(() {

                    });
                  }, child: Text("/"), style: OutlinedButton.styleFrom(
                    backgroundColor: selectedOperator==4 ? Colors.blue : Colors.transparent,
                    foregroundColor: selectedOperator==4 ? Colors.white : Colors.black,
                  ),)
                ],
              ),
              SizedBox(
                height: 11,
              ),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(onPressed: selectedOperator>0 ? (){
                  calculate(flag: selectedOperator);
                } : null, child: Text("Calculate")),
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


  int count = 0;
  bool isObscure = true;

  TextEditingController no1Controller = TextEditingController();
  TextEditingController no2Controller = TextEditingController();

  String result = "";
  int selectedOperator = 0;


}

void add(Function(int, int) test, int b){

}

///calculator ex:
///SizedBox(
//         width: double.infinity,
//         child: Padding(
//           padding: const EdgeInsets.symmetric(horizontal: 11.0),
//           child: Column(
//             children: [
//               Text("Calculator", style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),),
//               SizedBox(
//                 height: 11,
//               ),
//               TextField(
//                 controller: no1Controller,
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(21),
//                   ),
//                   labelText: "No 1*",
//                   hintText: "Enter No 1"
//                 ),
//               ),
//               SizedBox(
//                 height: 11,
//               ),
//               TextField(
//                 controller: no2Controller,
//                 keyboardType: TextInputType.number,
//                 decoration: InputDecoration(
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(21),
//                     ),
//                     labelText: "No 2*",
//                     hintText: "Enter No 2"
//                 ),
//               ),
//               SizedBox(
//                 height: 11,
//               ),
//               Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                 children: [
//                   OutlinedButton(onPressed: (){
//                     selectedOperator = 1;
//                     setState(() {
//
//                     });
//                   }, child: Text("+"), style: OutlinedButton.styleFrom(
//                     backgroundColor: selectedOperator==1 ? Colors.blue : Colors.transparent,
//                     foregroundColor: selectedOperator==1 ? Colors.white : Colors.black,
//                   ),),
//                   OutlinedButton(onPressed: (){
//                     selectedOperator = 2;
//                     setState(() {
//
//                     });
//                   }, child: Text("-"), style: OutlinedButton.styleFrom(
//                     backgroundColor: selectedOperator==2 ? Colors.blue : Colors.transparent,
//                     foregroundColor: selectedOperator==2 ? Colors.white : Colors.black,
//                   ),),
//                   OutlinedButton(onPressed: (){
//                     selectedOperator = 3;
//                     setState(() {
//
//                     });
//                   }, child: Text("*"), style: OutlinedButton.styleFrom(
//                     backgroundColor: selectedOperator==3 ? Colors.blue : Colors.transparent,
//                     foregroundColor: selectedOperator==3 ? Colors.white : Colors.black,
//                   ),),
//                   OutlinedButton(onPressed: (){
//                     selectedOperator = 4;
//                     setState(() {
//
//                     });
//                   }, child: Text("/"), style: OutlinedButton.styleFrom(
//                     backgroundColor: selectedOperator==4 ? Colors.blue : Colors.transparent,
//                     foregroundColor: selectedOperator==4 ? Colors.white : Colors.black,
//                   ),)
//                 ],
//               ),
//               SizedBox(
//                 height: 11,
//               ),
//               SizedBox(
//                 width: double.infinity,
//                 child: OutlinedButton(onPressed: selectedOperator>0 ? (){
//                   calculate(flag: selectedOperator);
//                 } : null, child: Text("Calculate")),
//               ),
//               SizedBox(
//                 height: 11,
//               ),
//               result!="" ? Text('Result : $result', style: TextStyle(fontSize: 16,),) : Container()
//             ],
//           ),
//         ),
//       )

///
/// Center(
//         child: Padding(
//           padding: const EdgeInsets.all(8.0),
//           child: Row(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//
//               Container(
//                 width: 200,
//                 height: 200,
//                 color: Colors.amber,
//               ),
//               Container(
//                 width: 200,
//                 height: 200,
//                 color: Colors.blue,
//               ),
//
//
//             ],
//           ),
//         ),
//       )

////*StatefulBuilder(
//                 builder: (_, ss) {
//                   print("StatefulBuilder builder called");
//                   return Column(
//                     children: [
//                       Text("$count", style: TextStyle(fontSize: 50)),
//                       SizedBox(height: 11),
//                       ElevatedButton(
//                         onPressed: () {
//                           count++;
//                           ss((){
//
//                           });
//
//                           print("count: $count");
//                         },
//                         child: Text("Increment"),
//                       ),
//                     ],
//                   );
//                 }
//               ),
//               StatefulBuilder(
//                 builder: (_, ss) {
//                   return TextField(
//                     obscureText: isObscure,
//                     decoration: InputDecoration(
//                       border: OutlineInputBorder(
//                         borderRadius: BorderRadius.circular(21),
//                       ),
//                       suffixIcon: IconButton(
//                         onPressed: () {
//                           isObscure = !isObscure;
//                           ss((){});
//                         },
//                         icon: Icon(
//                           isObscure ? Icons.visibility_off : Icons.visibility,
//                         ),
//                       ),
//                     ),
//                   );
//                 }
//               ),
//               TextField(
//                 obscureText: isObscure,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(21),
//                   ),
//                   suffixIcon: IconButton(
//                     onPressed: () {
//                       isObscure = !isObscure;
//                     },
//                     icon: Icon(
//                       isObscure ? Icons.visibility_off : Icons.visibility,
//                     ),
//                   ),
//                 ),
//               ),
//               TextField(
//                 obscureText: isObscure,
//                 decoration: InputDecoration(
//                   border: OutlineInputBorder(
//                     borderRadius: BorderRadius.circular(21),
//                   ),
//                   suffixIcon: IconButton(
//                     onPressed: () {
//                       isObscure = !isObscure;
//                     },
//                     icon: Icon(
//                       isObscure ? Icons.visibility_off : Icons.visibility,
//                     ),
//                   ),
//                 ),
//               ),*/
