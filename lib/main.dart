import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/widgets.dart';
import 'package:twitter_app/firebase_options.dart';

import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const TwitterApp());
}
