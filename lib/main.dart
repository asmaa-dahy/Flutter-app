import 'package:acne_detection/core/utils/router/app_router.dart';
import 'package:acne_detection/core/utils/service_locator/service_locator.dart';
import 'package:acne_detection/feature/home/data/model/local_model/local_model.dart';
import 'package:acne_detection/firebase_options.dart';
import 'package:flutter/material.dart';

import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async{
    WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
   await Supabase.initialize(
    url: 'https://abuhhxptphwlxmzovcoo.supabase.co',
    anonKey: 'sb_publishable_QO91ZBg3pLNM87MfcyB2jw_LOXvU9sh',
  );
  setUp();
    await dotenv.load(fileName: ".env");

  await Hive.initFlutter();
  Hive.registerAdapter(LocalScanModelAdapter());
await Hive.openBox<LocalScanModel>('scans');

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
     return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: AppRouter.router,
    );
  }
}