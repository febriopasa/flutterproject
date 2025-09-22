import 'package:flutter/material.dart';
import 'package:input/pages/home_page.dart';
import 'package:input/pages/register_page.dart';
import 'package:input/pages/diet.dart';
import 'package:input/pages/exercises.dart';
import 'package:input/pages/medical.dart';
import 'package:input/pages/yoga.dart';


void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Registrasi dan Navigasi',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
      ),
      initialRoute: '/',
      onGenerateRoute: (settings) {
        switch (settings.name) {
          case '/':
            return MaterialPageRoute(builder: (_) => const RegisterPage());
          case '/home':
            final args = settings.arguments as RegistrationData;
            return MaterialPageRoute(builder: (_) => HomePage(data: args));
          case '/diet':
            return MaterialPageRoute(builder: (_) => const DietPlanPage());
          case '/exercise':
            return MaterialPageRoute(builder: (_) => const ExercisePage());
          case '/medical':
            return MaterialPageRoute(builder: (_) => const MedicalPage());
          case '/yoga':
            return MaterialPageRoute(builder: (_) => const YogaPage());
          default:
            return MaterialPageRoute(builder: (_) => Scaffold(
              body: Center(child: Text('Unknown Route: ${settings.name}')),
            ),
            );
        }
      }
    );
  }
}

