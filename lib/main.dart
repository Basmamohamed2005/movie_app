import 'package:flutter/material.dart';
import 'package:movies_app/Auth/forget_password_screen.dart';
import 'package:movies_app/core/theme_app/app_theme.dart';
import 'package:movies_app/l10n/translations/app_localizations.dart';
import 'package:movies_app/providers/app_config_provider.dart';
import 'package:movies_app/ui/home/home_screen.dart';
import 'package:movies_app/ui/splash_screen.dart';
import 'package:provider/provider.dart';

import 'Auth/login_screen.dart';
import 'Auth/register_screen.dart';

void main(){
  runApp(ChangeNotifierProvider(create: (context)=>AppConfigProvider(),
      child: MyApp()));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
   var appConfigProvider=Provider.of<AppConfigProvider>(context);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      localizationsDelegates:AppLocalizations.localizationsDelegates ,
      supportedLocales:AppLocalizations.supportedLocales ,
      locale: Locale(appConfigProvider.local),
      theme: AppTheme.theme,
      routes: {
        SplashScreen.routeName:(context)=>SplashScreen(),
        HomeScreen.routeName:(context)=>HomeScreen(),
        ForgetPasswordScreen.routeName:(context)=>ForgetPasswordScreen(),
        LoginScreen.routeName:(context)=>LoginScreen(),
        RegisterScreen.routeName:(context)=>RegisterScreen(),


      },
      initialRoute: RegisterScreen.routeName,

    );
  }
}
