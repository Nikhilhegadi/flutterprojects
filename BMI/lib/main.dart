import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.lightGreen),
      ),
      home: const MyHomePage(title: 'Body Mass Index Calculator'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var wtController = TextEditingController();
  var ftController = TextEditingController();
  var inController = TextEditingController();
  var result ="";
  var bgcolor = Colors.indigoAccent.shade200;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("YOUR BMI"),
      ),
      body: Container(
        // color: Colors.amberAccent,
        child: Center(
          child: Container(
            //color: Colors.amber,
            color: bgcolor,
            width:300,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('BMI ',style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900)
                  ,),
                SizedBox(
                  height: 21,
                ),
                TextField(
                  controller: wtController,
                  decoration: InputDecoration(
                    label: Text("Enter your weight in the kgs:"),
                    prefixIcon: Icon(Icons.line_weight),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(
                  height: 21,
                ),

                TextField(
                  controller: ftController,
                  decoration: InputDecoration(
                    label: Text("Enter your height in the feet:"),
                    prefixIcon: Icon(Icons.height),
                  ),
                  keyboardType: TextInputType.number,
                ),

                SizedBox(
                  height: 21,
                ),
                TextField(
                  controller: inController,
                  decoration: InputDecoration(
                    label: Text("Enter your height in the inch:"),
                    prefixIcon: Icon(Icons.height),
                  ),
                  keyboardType: TextInputType.number,
                ),
                SizedBox(height: 16,),

                ElevatedButton(onPressed: (){
                  var wt = wtController.text.toString();
                  var ft = ftController.text.toString();
                  var inch = inController.text.toString();

                  if(wt!="" && ft!=""){
                    //bmi calculation
                    var iWt = int.parse(wt);
                    var iFt = int.parse(ft);
                    var iInch =int.parse(inch);

                    var tInch = (iFt*12) + iInch;

                    var tCm = tInch*2.54;

                    var tM = tCm/100;

                    var bmi =iWt/(tM*tM);

                    //change color to result
                    var msg= "";
                    if(bmi>25){
                      msg = "You're overweight!";
                      bgcolor= Colors.orange.shade200;
                    }else if(bmi<18){
                      msg ="You're UnderWeight!";
                      bgcolor= Colors.red.shade200;
                    }
                    else{
                      msg ="You're healthy!!";
                      bgcolor=Colors.green.shade200;
                    }
                    result= "$bmi \n Your BMI is :${bmi.toStringAsFixed(2)}";
                    setState(() {
                    });
                  }
                  else{
                    setState(() {
                      result = "Please fill all the required blanks!!";
                    });
                  }

                }, child: Text("Calculate")),
                Text(result, style: TextStyle(fontSize: 30,),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
