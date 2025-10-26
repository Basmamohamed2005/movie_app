import 'package:flutter/material.dart';
import 'package:movies_app/core/App_Images/App_Images.dart';
import 'package:movies_app/l10n/translations/app_localizations.dart';

class ForgetPasswordScreen extends StatefulWidget {
  static String routeName = "ForgetPasswordScreen";

  const ForgetPasswordScreen({super.key});

  @override
  State<ForgetPasswordScreen> createState() => _ForgetPasswordScreenState();
}

class _ForgetPasswordScreenState extends State<ForgetPasswordScreen> {
  TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(AppLocalizations.of(context)!.resetPassword)),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [Flexible(child: Image.asset(AppAssets.forgetPassword))],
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
          FilledButton(
            onPressed: () {},
            child: Row(mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(AppLocalizations.of(context)!.verifyEmail),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
