import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

void main(){
  runApp(forBmi());
}
class forBmi extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
   return MaterialApp(
     home: mybmi(),

   );
  }
}
class mybmi extends StatefulWidget {
  @override
  State<mybmi> createState()  =>_bmiState();
}
class _bmiState extends State <mybmi> {

  var wt= TextEditingController();
  var hif= TextEditingController();
  var hii= TextEditingController();
  var result="";
  var bgColor= Colors.yellow.shade50;
  @override
  Widget build(BuildContext context) {
   return Scaffold(
     appBar: AppBar(
       title: Text('BMI Calculator'),
       backgroundColor: Colors.blue,
     ),

     body: Container(
       color: bgColor,
       child: Center(
         child: Container(
           width: 300,


           child: Center(
             child: Column(

               mainAxisAlignment: MainAxisAlignment.center,
               crossAxisAlignment: CrossAxisAlignment.center,
               children: [
                 Text('Calculate YOur BMI ', style: TextStyle(fontSize: 24),),

                 SizedBox(
                   height: 20,
                 ),
                 TextField(
                   controller: wt,
                   decoration: InputDecoration(
                     hintText: 'Enter you wights',
                     prefixIcon: Icon(Icons.line_weight)
                   ),

                 ),

                 SizedBox(
                   height: 20,
                 ),
                 TextField(
                   controller: hif,
                   decoration: InputDecoration(
                     prefixIcon: Icon(Icons.height),
                     hintText: 'Enter you height in feet '
                   ),
                   keyboardType: TextInputType.number,
                 ),

                 SizedBox(
                   height: 20,
                 ),
                 TextField(
                   controller: hii,
                   decoration: InputDecoration(
                     prefixIcon: Icon(Icons.height),
                     hintText: 'Enter your wight in inches'
                   ),
                 ),

                 SizedBox(
                   height: 20,
                 ),
                 ElevatedButton(onPressed: (){
                   var Rwt= wt.text.toString();
                   var Rhf=hif.text.toString();
                   var Rhi = hii.text.toString();

                   if ( Rwt != "" && Rhf != "" && Rhi != ""){

                     var iwt=int.parse(Rwt);
                     var ift=int.parse(Rhf);
                     var inc= int.parse(Rhi);


                     var Tinch= ift*12+ inc;
                     var Tcm = Tinch * 2.54;
                     var HM = Tcm/100;

                     var BMI= iwt/ ( HM* HM);
                     var msg="";

                     if ( BMI > 25){
                       msg=" You are Too Mota ";
                       bgColor = Colors.orange;
                     }
                     else if ( BMI< 18){
                       msg= " YOu are under weight";
                       bgColor = Colors.red.shade200;

                     }
                     else{
                       msg= " You are healty";
                       bgColor = Colors.green.shade600;
                     }
                     setState(() {
                       result= " $msg \n You BMI is ${BMI.toStringAsFixed(2)}";
                     });


                   }
                   else{
                    setState(() {
                      result= "Enter Valid  Input Please";
                    });
                   }
                 }, child: Text('Calculate', style: TextStyle( fontSize: 24),)),

                 Text(result)
               ],

             ),
           ),

         ),
       ),
     ),
   );
  }
}
