import 'package:flutter/material.dart';
import 'app/app.dart';
import 'injection/injection_container.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  init(); // DI setup

  runApp(const MyApp());
}