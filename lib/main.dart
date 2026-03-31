import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:provider_practise/providers/getproducts.dart';
import 'package:provider_practise/screens/homescreen.dart';

void main() async{
  runApp(
    MultiProvider(providers: [
      ChangeNotifierProvider(create: (_)=>ProductProvider(),)
    ],
    child: MyApp(),)
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const Homescreen(),
    );
  }
}

