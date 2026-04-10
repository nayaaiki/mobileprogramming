import 'package:flutter/material.dart';
import 'package:flutter_application_1/ui/produk_form.dart';

void main () {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Aplikasi Flutter Pertama', home: Produkform());
  }
}

 