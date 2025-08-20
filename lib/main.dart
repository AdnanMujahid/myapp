import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'ViewModel/person_viewmodel.dart';
import 'View/person_view.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MVVM Person App',
      home: ChangeNotifierProvider(
        create: (context) => PersonViewModel(),
        child: PersonView(),
      ),
    );
  }
}
