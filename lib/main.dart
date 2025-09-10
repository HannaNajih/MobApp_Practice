import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
//import 'package:flutter_localizations/flutter_localizations.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(

      localizationsDelegates: const[GlobalMaterialLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
        ],
        locale: const Locale('fa', ''), // Optional: force farsi by default
        supportedLocales: const[
          Locale('fa',''),//farsi
          Locale('ku', 'IQ'),  // Central Kurdish
        ],
        theme: ThemeData(
      fontFamily: 'Lalezar',
      textTheme: TextTheme(
        headlineLarge: TextStyle(
          fontFamily:'Lalezar',
          fontSize: 20,
          fontWeight: FontWeight.w700
          ),
      bodySmall: TextStyle(
          fontFamily:'Lalezar',
          fontSize: 12,
          fontWeight: FontWeight.w200
          ),
          headlineMedium: TextStyle(
          fontFamily:'Lalezar',
          fontSize: 15,
          fontWeight: FontWeight.w500
          ),
      )
        ),
        debugShowCheckedModeBanner: false,
      home:HomePage(),
      );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold( 
      appBar:AppBar(
        elevation: 1,
        shadowColor: Colors.black87,
        backgroundColor: Colors.tealAccent,
        title: Align(alignment: Alignment.centerRight,child: Text("متن ساختگی ",
        style: Theme.of(context).textTheme.headlineLarge,),),
        leading: Padding(padding: const EdgeInsets.all(8),
            child: Align(alignment:Alignment.centerLeft,child: Image.asset("assets/images/menu.png",
            height:50,
            width: 50,),),
          ), 
      actions: [Padding(padding:const EdgeInsets.all(1),child: Align(alignment:Alignment.centerRight, child:Image.asset("assets/images/currency.png",
          height: 50,
          width: 50,) ,)) 
        
      ],
      ),
        body: Padding(
    padding: const EdgeInsets.all(12.0),
    child: Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
             SizedBox(width: 8,
             height: 20,),
             
            Image.asset("assets/images/logo.jpg",height: 20,
            width: 20,),
            Text(' متن ساختگی ؟',
            style: Theme.of(context).textTheme.headlineMedium),
           
          ],
        ),
        SizedBox(height: 20,),
        Text("لورم ایپسوم متن ساختگی با تولید سادگی نامفهوم لورم ایپسوم متن ساختگی با تولید سادگی نامفهوم از صنعت چاپ، و با استفاده از طراحان گرافیک است. چاپگرها و متون بلکه روزنامه و مجله در ستون و سطرآنچنان که لازم است،از صنعت چاپ، و با استفاده از طراحان گرافیک است",
        textDirection: TextDirection.rtl,
        style: Theme.of(context).textTheme.bodySmall,),
        SizedBox(height: 20,),
        Container(height: 35,width: double.infinity,
        decoration: BoxDecoration(borderRadius: BorderRadius.all(Radius.circular(1000),
        ),color: Color.fromARGB(255, 130, 130, 130)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text("اول ",style: Theme.of(context).textTheme.bodyMedium,),
              Text("دوم ",style: Theme.of(context).textTheme.bodyMedium,),
              Text("سوم ",style: Theme.of(context).textTheme.bodyMedium,),
            ],
          ),
        ),
        Container(
          width: double.infinity,
          height: 350,
          decoration: BoxDecoration(),
          child: ListView.builder(
            physics: BouncingScrollPhysics(),
            itemCount: 4,
            itemBuilder:(BuildContext context,int position){
              return Padding(
                padding: const EdgeInsets.fromLTRB(0,6,0,6),
                child: Container(
                  width: double.infinity,
                  height: 90,
                  decoration: BoxDecoration(
                    boxShadow: <BoxShadow>[
                      BoxShadow(blurRadius: 1.0, color: Colors.grey)
                    ],color: Colors.white,
                    borderRadius: BorderRadius.circular(1000)
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
              Text("اول ",style: Theme.of(context).textTheme.bodyMedium,),
              Text("دوم ",style: Theme.of(context).textTheme.bodyMedium,),
              Text("سوم ",style: Theme.of(context).textTheme.bodyMedium,),
                    ],
                  ),
                ),
              );
            },
        )
    )],
    ),
        ),
    );
  }
}

