import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:movies_app/Auth/forget_password_screen.dart';
import 'package:movies_app/Auth/register_screen.dart';
import 'package:movies_app/core/App_Images/App_Images.dart';
import 'package:movies_app/core/theme_app/app_colors.dart';
import 'package:movies_app/l10n/translations/app_localizations.dart';
import 'package:movies_app/ui/home/home_screen.dart';
import 'package:movies_app/ui/switch_language/Switch_language_theme.dart';

class LoginScreen extends StatefulWidget {
  static String routeName = "LoginScreen";

  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool passwordVisible = false;

  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Image.asset(AppAssets.logoPlayInSplashScreen)],
          ),
          TextFormField(
            controller: emailController,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.email),
              hintText: AppLocalizations.of(context)!.email,
            ),
          ),
          SizedBox(height: 20),
          TextFormField(
            obscureText: !passwordVisible,
            controller: passwordController,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.lock),
              hintText: AppLocalizations.of(context)!.password,
              suffixIcon: InkWell(
                onTap: () {
                  setState(() {
                    passwordVisible = !passwordVisible;
                  });
                },
                child: Icon(
                  passwordVisible ? Icons.visibility : Icons.visibility_off,
                ),
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pushNamed(context, ForgetPasswordScreen.routeName);
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [Text(AppLocalizations.of(context)!.forgetPassword)],
            ),
          ),
          SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              Navigator.pushReplacementNamed(context, HomeScreen.routeName);
            },
            child: Text(AppLocalizations.of(context)!.login),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(AppLocalizations.of(context)!.dontHaveAccount),
              TextButton(
                onPressed: () {
                  Navigator.pushNamed(context, RegisterScreen.routeName);
                },
                child: Text(AppLocalizations.of(context)!.createOne),
              ),
            ],
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(width: 100, child: Divider(color: AppColors.gold)),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  AppLocalizations.of(context)!.oR,
                  style: TextStyle(color: AppColors.gold),
                ),
              ),
              SizedBox(width: 100, child: Divider(color: AppColors.gold)),
            ],
          ),
          SizedBox(height: 24),
          FilledButton(
            onPressed: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset('assets/images/google.png',color: AppColors.darkGray,),
                SizedBox(width: 8),
                Text(AppLocalizations.of(context)!.loginWithGoogle),
              ],
            ),
          ),
          SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [LanguageSwitch()],
          ),
        ],
      ),
    );
  }
}
