import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/core/App_Images/App_Images.dart';
import 'package:movies_app/l10n/translations/app_localizations.dart';
import 'package:movies_app/ui/switch_language/Switch_language_theme.dart';

class RegisterScreen extends StatefulWidget {
  static String routeName = "RegisterScreen";

  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  TextEditingController emailController = TextEditingController();
  bool passwordVisible = false;
  bool rePasswordVisible = false;
  List<String> imgList = [
    AppAssets.avatar1,
    AppAssets.avatar2,
    AppAssets.avatar3,
    AppAssets.avatar4,
    AppAssets.avatar5,
    AppAssets.avatar6,
    AppAssets.avatar7,
    AppAssets.avatar8,
    AppAssets.avatar9,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.register)),
      body: ListView(
        padding: EdgeInsets.all(8),
        children: [
          CarouselSlider(
            items: imgList
                .map(
                  (e) {
                    return Builder(builder: (BuildContext context) {
                      return Container(
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset(
                          e,
                          fit: BoxFit.fitHeight,
                          width: double.infinity,
                        ),
                      );
                    },);
                  }
                )
                .toList(),
            options: CarouselOptions(
              height: 120 ,
              viewportFraction: 0.3,
              enlargeFactor: 0.3,
              enlargeCenterPage: true,
              aspectRatio:  0.7 ,
            ),
          ),
          SizedBox(height: 10),
          Row(mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(AppLocalizations.of(context)!.avatar,style: Theme.of(context).textTheme.bodyLarge,),
            ],
          ),
          SizedBox(height: 10),
          TextFormField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.person),
              hintText: AppLocalizations.of(context)!.name,
            ),
          ),
          SizedBox(height: 16),
          TextFormField(
            controller: emailController,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.email),
              hintText: AppLocalizations.of(context)!.email,
            ),
          ),
          SizedBox(height: 16),
          TextFormField(
            obscureText: !passwordVisible,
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
          SizedBox(height: 16),
          TextFormField(
            obscureText: !rePasswordVisible,
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.lock),
              hintText: AppLocalizations.of(context)!.confirmPassword,
              suffixIcon: InkWell(
                onTap: () {
                  setState(() {
                    rePasswordVisible = !rePasswordVisible;
                  });
                },
                child: Icon(
                  rePasswordVisible ? Icons.visibility : Icons.visibility_off,
                ),
              ),
            ),
          ),
          SizedBox(height: 16),
          TextFormField(
            decoration: InputDecoration(
              prefixIcon: Icon(Icons.phone),
              hintText: AppLocalizations.of(context)!.phoneNumber,
            ),
          ),
          SizedBox(height: 20),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: Text(AppLocalizations.of(context)!.createAccount),
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(AppLocalizations.of(context)!.alreadyHaveAccount),
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                child: Text(AppLocalizations.of(context)!.login),
              ),
            ],
          ),
          SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [LanguageSwitch()],
          ),
        ],
      ),
    );
  }
}
