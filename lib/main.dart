import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'features/login/presentations/screens/login_screen.dart';
import 'features/refferal_history/presentation/screens/refferal_history_screens.dart';
import 'features/refferal_wallet/presentation/screens/refferal_wallet.dart';

void main() {
  runApp(
    ProviderScope(
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:AuthScreen() ,

    );
  }
}
