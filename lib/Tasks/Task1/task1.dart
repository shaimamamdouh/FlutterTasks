import 'package:flutter/material.dart';

class Task1App extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return  MaterialApp(// بتديني حاجات جاهزة زي ديزاينز و نافيجيشن وثيم واعدادات و سكافولد
      home: // برامتر جوا ماتيريال اب اول شاشاة تظهر لما افتح التطبيق
      Scaffold(// دي ويدجت اللي اختارت احطها في الهوم اقدر احط اي حاجة بس دي لايأوت يوفر اب بار و بودي شكل الصفحة يعني
          appBar: // برامتر جوا سكافولد
          AppBar(// ويدجت اللي اخدها برامتر اب بار
            centerTitle:true ,
            title: Text("Flutter layout demo",style: TextStyle(fontSize: 30,color: Colors.black,fontWeight: FontWeight.bold),),
          ),
          body: Column(
            children: [
              Image.asset("assets/images/1_cWklGlA01JspimzBenSUKA.jpg",width: double.infinity,fit: BoxFit.cover,),
              Row(
                children: [
                    Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: Column(
                        children: [
                          Text("Oeschinen Lake Campground",style: TextStyle(fontSize:12,color: Colors.black,fontWeight: FontWeight.bold),),
                          Text("kandersteg Switzerrand",style: TextStyle(fontSize:14,color: Colors.grey ),)
                        ],
                      ),
                    ),
                  Padding(
                    padding: const EdgeInsets.only(left: 120,top: 10),
                    child: Row(
                      children: [
                        Icon(Icons.star,color: Colors.orange,),
                        Text("  41")
                      ],
                    ),
                  )
                ],
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 90.0),
                child: Row(
                  children: [
                    Column(
                      children: [
                        Icon(Icons.phone,color: Colors.deepPurple,),
                        Text("CALL")
                      ],
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 50.0),
                      child: Column(
                        children: [
                          Icon(Icons.route,color: Colors.deepPurple,),
                          Text("ROUTE")
                        ],
                      ),
                    ),
                    Column(
                      children: [
                        Icon(Icons.share,color: Colors.deepPurple,),
                        Text("SHARE")
                      ],
                    )
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(30.0),
                child: Text(" Flutter is an open-source framework developed by Google for building cross-platform applications using the Dart programming language. It allows developers to create apps for Android, iOS, web, and desktop using a single codebase, saving time and effort compared to developing separate applications for each platform "
                    "lutter is based on the concept of widgets, where everything in the user interface is considered a widget, from simple elements like text and images to complex layouts. This approach makes UI development highly flexible and reusable, as widgets can be easily combined to create different designs."),
              )

            ],
          )
      ),
    );
  }
}