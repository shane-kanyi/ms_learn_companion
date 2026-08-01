import 'package:flutter/material.dart';

import 'router.dart';
import 'theme.dart';
import '../core/constants/app_strings.dart';

class MsLearnCompanionApp extends StatelessWidget {
  const MsLearnCompanionApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: AppStrings.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      routerConfig: appRouter,
    );
  }
}
