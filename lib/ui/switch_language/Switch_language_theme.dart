import 'package:animated_toggle_switch/animated_toggle_switch.dart';
import 'package:flutter/material.dart';
import 'package:movies_app/providers/app_config_provider.dart';
import 'package:provider/provider.dart';

class LanguageSwitch extends StatefulWidget {
  const LanguageSwitch({super.key});

  @override
  State<LanguageSwitch> createState() => _LanguageSwitchState();
}
class _LanguageSwitchState extends State<LanguageSwitch> {
  @override
  Widget build(BuildContext context) {
   var provider= Provider.of<AppConfigProvider>(context);
    return AnimatedToggleSwitch<String>.rolling(
      iconBuilder: ( value,  selected) {
        if(value=="en"){
          return Image.asset("assets/images/LR.png");
        }
        else{
          return Image.asset("assets/images/EG.png");
        }
      },
      onChanged: (local){
        provider.ChangeLocal(local);
      },
      current: provider.local,
      values: ["en","ar"],
      styleBuilder: (i) => ToggleStyle(indicatorColor:Theme.of(context).colorScheme.secondary ),
      style: ToggleStyle(
        borderColor: Theme.of(context).colorScheme.primary,

      ),
    );
  }
}
